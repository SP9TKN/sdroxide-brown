//! What kind of drive a folder is on, and how much room it has left.
//!
//! The I/Q ring buffer writes around the clock — tens of gigabytes a day — and
//! that is wear an SSD pays for in its rated write endurance, while a spinning
//! disk does not. So the settings page says which one the chosen folder is on,
//! and the recorder keeps an eye on the free space.
//!
//! The drive type is asked of Windows the way `Get-PhysicalDisk` asks it: the
//! storage stack's "seek penalty" property of the volume, which a rotating disk
//! has and flash does not. No administrator rights are needed. A USB bridge
//! that does not pass the question through answers nothing, and that is
//! reported as unknown rather than guessed.

use std::path::{Path, PathBuf};

/// The physical kind of drive behind a volume.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DriveKind {
    /// A rotating disk: the storage stack reports a seek penalty.
    Hdd,
    /// Flash (SSD, NVMe, a memory stick): no seek penalty.
    Ssd,
    /// The volume did not say (some USB bridges, network shares, other
    /// systems).
    Unknown,
}

/// What the settings page and the recorder want to know about a folder's
/// drive.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct DriveInfo {
    pub kind: DriveKind,
    /// The volume Windows itself runs from.
    pub system: bool,
    /// The volume's root as Windows names it (`E:\`), when known.
    pub root: Option<String>,
    pub free_bytes: Option<u64>,
    pub total_bytes: Option<u64>,
}

/// The nearest folder at or above `path` that exists — a folder not yet created
/// is on the drive its first existing parent is on.
fn existing_ancestor(path: &Path) -> Option<PathBuf> {
    let mut p = Some(path);
    while let Some(dir) = p {
        if dir.exists() {
            return Some(dir.to_path_buf());
        }
        p = dir.parent();
    }
    None
}

/// Free and total bytes on the volume holding `path` (which need not exist
/// yet).
pub fn free_space(path: &Path) -> Option<(u64, u64)> {
    let dir = existing_ancestor(path)?;
    imp::free_space(&dir)
}

/// Everything [`DriveInfo`] holds, for `path` (which need not exist yet).
pub fn drive_info(path: &Path) -> DriveInfo {
    let Some(dir) = existing_ancestor(path) else {
        return DriveInfo { kind: DriveKind::Unknown, system: false, root: None, free_bytes: None, total_bytes: None };
    };
    let root = imp::volume_root(&dir);
    let kind = root.as_deref().map(imp::drive_kind).unwrap_or(DriveKind::Unknown);
    let system = root.as_deref().is_some_and(is_system_root);
    let (free_bytes, total_bytes) = match imp::free_space(&dir) {
        Some((f, t)) => (Some(f), Some(t)),
        None => (None, None),
    };
    DriveInfo { kind, system, root, free_bytes, total_bytes }
}

/// Whether a volume root (`C:\`) is the one Windows runs from.
fn is_system_root(root: &str) -> bool {
    let Some(sys) = std::env::var_os("SystemDrive") else { return false };
    let sys = sys.to_string_lossy().trim_end_matches(['\\', '/']).to_ascii_uppercase();
    !sys.is_empty() && root.trim_end_matches(['\\', '/']).eq_ignore_ascii_case(&sys)
}

#[cfg(windows)]
mod imp {
    use super::DriveKind;
    use std::ffi::OsStr;
    use std::os::windows::ffi::OsStrExt;
    use std::path::Path;

    type Handle = isize;
    const INVALID_HANDLE_VALUE: Handle = -1;
    const FILE_SHARE_READ: u32 = 1;
    const FILE_SHARE_WRITE: u32 = 2;
    const OPEN_EXISTING: u32 = 3;
    const IOCTL_STORAGE_QUERY_PROPERTY: u32 = 0x002D_1400;
    /// `STORAGE_PROPERTY_ID::StorageDeviceSeekPenaltyProperty`.
    const STORAGE_DEVICE_SEEK_PENALTY_PROPERTY: u32 = 7;

    #[link(name = "kernel32")]
    unsafe extern "system" {
        fn CreateFileW(
            name: *const u16,
            access: u32,
            share: u32,
            security: *mut core::ffi::c_void,
            disposition: u32,
            flags: u32,
            template: Handle,
        ) -> Handle;
        fn DeviceIoControl(
            device: Handle,
            code: u32,
            in_buf: *const core::ffi::c_void,
            in_len: u32,
            out_buf: *mut core::ffi::c_void,
            out_len: u32,
            returned: *mut u32,
            overlapped: *mut core::ffi::c_void,
        ) -> i32;
        fn CloseHandle(h: Handle) -> i32;
        fn GetDiskFreeSpaceExW(
            dir: *const u16,
            free_to_caller: *mut u64,
            total: *mut u64,
            total_free: *mut u64,
        ) -> i32;
        fn GetVolumePathNameW(path: *const u16, out: *mut u16, len: u32) -> i32;
    }

    fn wide(s: &OsStr) -> Vec<u16> {
        s.encode_wide().chain(std::iter::once(0)).collect()
    }

    pub(super) fn free_space(dir: &Path) -> Option<(u64, u64)> {
        let name = wide(dir.as_os_str());
        let (mut free, mut total, mut all_free) = (0u64, 0u64, 0u64);
        // SAFETY: a NUL-terminated path and three writable u64s.
        let ok = unsafe { GetDiskFreeSpaceExW(name.as_ptr(), &mut free, &mut total, &mut all_free) };
        (ok != 0).then_some((free, total))
    }

    pub(super) fn volume_root(dir: &Path) -> Option<String> {
        let name = wide(dir.as_os_str());
        let mut out = [0u16; 512];
        // SAFETY: a NUL-terminated path and a buffer of the stated length.
        let ok = unsafe { GetVolumePathNameW(name.as_ptr(), out.as_mut_ptr(), out.len() as u32) };
        if ok == 0 {
            return None;
        }
        let len = out.iter().position(|&c| c == 0).unwrap_or(out.len());
        Some(String::from_utf16_lossy(&out[..len]))
    }

    pub(super) fn drive_kind(root: &str) -> DriveKind {
        // Only a drive-letter volume can be opened as `\\.\X:`; a mounted
        // folder or a network share stays unknown.
        let bytes = root.as_bytes();
        if bytes.len() < 2 || bytes[1] != b':' || !bytes[0].is_ascii_alphabetic() {
            return DriveKind::Unknown;
        }
        let device = format!(r"\\.\{}:", bytes[0] as char);
        let name = wide(OsStr::new(&device));
        // SAFETY: plain Win32 calls on a NUL-terminated name; zero access is
        // enough for IOCTL_STORAGE_QUERY_PROPERTY, so no rights are needed.
        unsafe {
            let h = CreateFileW(
                name.as_ptr(),
                0,
                FILE_SHARE_READ | FILE_SHARE_WRITE,
                core::ptr::null_mut(),
                OPEN_EXISTING,
                0,
                0,
            );
            if h == INVALID_HANDLE_VALUE {
                return DriveKind::Unknown;
            }
            // STORAGE_PROPERTY_QUERY { PropertyId, QueryType = standard, pad }.
            let mut query = [0u32; 3];
            query[0] = STORAGE_DEVICE_SEEK_PENALTY_PROPERTY;
            // DEVICE_SEEK_PENALTY_DESCRIPTOR { Version, Size, IncursSeekPenalty }.
            let mut out = [0u8; 12];
            let mut got = 0u32;
            let ok = DeviceIoControl(
                h,
                IOCTL_STORAGE_QUERY_PROPERTY,
                query.as_ptr().cast(),
                12,
                out.as_mut_ptr().cast(),
                out.len() as u32,
                &mut got,
                core::ptr::null_mut(),
            );
            CloseHandle(h);
            if ok == 0 || got < 9 {
                return DriveKind::Unknown;
            }
            if out[8] != 0 { DriveKind::Hdd } else { DriveKind::Ssd }
        }
    }
}

#[cfg(not(windows))]
mod imp {
    use super::DriveKind;
    use std::path::Path;

    pub(super) fn free_space(_dir: &Path) -> Option<(u64, u64)> {
        None
    }
    pub(super) fn volume_root(_dir: &Path) -> Option<String> {
        None
    }
    pub(super) fn drive_kind(_root: &str) -> DriveKind {
        DriveKind::Unknown
    }
}
