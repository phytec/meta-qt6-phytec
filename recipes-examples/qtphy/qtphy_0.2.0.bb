SUMMARY = "PHYTEC's Qt6 reference demo implementation"
HOMEPAGE = "https://github.com/phytec/qtphy"

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=ad96fc5ccd38a6b654d43bd52c4724ac"

SRC_URI = " \
    https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz \
    file://${BPN}.service \
"
SRC_URI[sha256sum] = "3f21f7520aed2331ca934af04b2f3b47b9395d1eacb070313913c226e84be61a"

inherit qt6-qmake systemd

PACKAGES =+ "${PN}-service"
SYSTEMD_SERVICE:${PN}-service = "${BPN}.service"
SYSTEMD_PACKAGES = "${PN}-service"

DEPENDS = "packagegroup-qt6-essentials qtmultimedia"

do_install:append () {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/${BPN}.service ${D}${systemd_system_unitdir}
}

FILES:${PN}-service += " \
    ${systemd_system_unitdir}/${BPN}.service \
"

RDEPENDS:${PN} += " \
    qtmultimedia \
    ${@bb.utils.contains('DISTRO_FEATURES', 'wayland', 'qtwayland', '', d)} \
    qtvirtualkeyboard \
"
RDEPENDS:${PN}-service += " \
    weston \
    weston-init \
"
