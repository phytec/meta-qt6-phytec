FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://90-weston.rules \
"

do_install:append () {
    install -d ${D}${nonarch_base_libdir}/udev/rules.d/
    install -m 0644 ${UNPACKDIR}/90-weston.rules \
                    ${D}${nonarch_base_libdir}/udev/rules.d/
}

FILES:${PN} += " \
    ${nonarch_base_libdir}/udev/rules.d/90-weston.rules \
"

PACKAGECONFIG:remove:am62lxx = "egl"
SIMPLECLIENTS:am62lxx = "damage"
