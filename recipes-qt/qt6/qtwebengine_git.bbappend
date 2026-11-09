FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"

SRC_URI += " \
    file://chromium/0003-skcms-Extend-fpu-neon-fp16-pragma-scope-to-cover-run.patch;patchdir=src/3rdparty \
"
