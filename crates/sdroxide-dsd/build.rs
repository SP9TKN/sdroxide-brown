//! Builds the vendored digital voice decoder: DSDcc and the mbelib it speaks through.

use std::path::PathBuf;

const DSDCC: &[&str] = &[
    "descramble.cpp",
    "dmr.cpp",
    "dsd_decoder.cpp",
    "dsd_filters.cpp",
    "dsd_logger.cpp",
    "dsd_mbe.cpp",
    "dsd_opts.cpp",
    "dsd_state.cpp",
    "dsd_symbol.cpp",
    "dsd_sync.cpp",
    "dstar.cpp",
    "ysf.cpp",
    "dpmr.cpp",
    "nxdn.cpp",
    "nxdnconvolution.cpp",
    "nxdncrc.cpp",
    "nxdnmessage.cpp",
    "p25p1_heuristics.cpp",
    "dsd_upsample.cpp",
    "fec.cpp",
    "viterbi.cpp",
    "viterbi3.cpp",
    "viterbi5.cpp",
    "crc.cpp",
    "pn.cpp",
    "mbefec.cpp",
    "locator.cpp",
    "phaselock.cpp",
    "timeutil.cpp",
];

const MBELIB: &[&str] =
    &["ecc.c", "mbelib.c", "ambe3600x2400.c", "ambe3600x2450.c", "imbe7100x4400.c", "imbe7200x4400.c"];

fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    if std::env::var_os("CARGO_FEATURE_NATIVE").is_none() {
        return;
    }
    let manifest = PathBuf::from(std::env::var("CARGO_MANIFEST_DIR").unwrap());
    let dsdcc = manifest.join("../../vendor/dsdcc");
    let mbelib = manifest.join("../../vendor/mbelib");

    let mut c = cc::Build::new();
    c.warnings(false).opt_level(2).include(&mbelib);
    for f in MBELIB {
        c.file(mbelib.join(f));
    }
    c.compile("sdrx_mbelib");

    let mut cxx = cc::Build::new();
    cxx.cpp(true)
        .warnings(false)
        .opt_level(2)
        .std("gnu++14")
        .define("DSD_USE_MBELIB", None)
        .define("dsdcc_STATIC", None)
        .include(&dsdcc)
        .include(&mbelib)
        .file(manifest.join("src/shim.cpp"));
    for f in DSDCC {
        cxx.file(dsdcc.join(f));
    }
    // Linked statically below, as in `sdroxide-drm`: asking cc for it by name would
    // pull libstdc++-6.dll into an .exe meant to run without MSYS2 on the PATH.
    cxx.cpp_link_stdlib(None::<&str>);
    cxx.compile("sdrx_dsdcc");

    if std::env::var("CARGO_CFG_TARGET_ENV").as_deref() == Ok("gnu")
        && std::env::var("CARGO_CFG_TARGET_OS").as_deref() == Ok("windows")
    {
        println!("cargo:rustc-link-lib=static:-bundle=stdc++");
        println!("cargo:rustc-link-lib=static:-bundle=winpthread");
    }
    println!("cargo:rerun-if-changed=src/shim.cpp");
    println!("cargo:rerun-if-changed=../../vendor/dsdcc");
    println!("cargo:rerun-if-changed=../../vendor/mbelib");
}
