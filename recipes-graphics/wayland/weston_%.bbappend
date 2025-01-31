FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://90-weston.rules \
"

do_install:append () {
    install -d ${D}${nonarch_base_libdir}/udev/rules.d/
    install -m 0644 ${WORKDIR}/90-weston.rules \
                    ${D}${nonarch_base_libdir}/udev/rules.d/
}

FILES:${PN} += " \
    ${nonarch_base_libdir}/udev/rules.d/90-weston.rules \
"

PACKAGECONFIG:remove:mx91-generic-bsp = "egl"
SIMPLECLIENTS:mx91-generic-bsp = "damage"
