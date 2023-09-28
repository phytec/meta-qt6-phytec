SUMMARY = "PHYTEC's Qt6 reference demo implementation"
HOMEPAGE = "https://github.com/phytec/qtphy"

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=ad96fc5ccd38a6b654d43bd52c4724ac"

SRC_URI = " \
    git://github.com/phytec/qtphy;protocol=https;branch=main \
    file://${BPN}.service \
"
SRCREV = "226e1decf971947896d48dc447a355a7eb6b7823"

PKGV = "${GITPKGVTAG}"
PV = "0.2.0+git${SRCPV}"

S = "${WORKDIR}/git"

inherit qt6-qmake systemd gitpkgv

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
