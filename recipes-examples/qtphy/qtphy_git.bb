SUMMARY = "PHYTEC's Qt6 reference demo implementation"
HOMEPAGE = "https://github.com/phytec/qtphy"

LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=ad96fc5ccd38a6b654d43bd52c4724ac"

SRC_URI = " \
    git://github.com/phytec/qtphy;protocol=https;branch=main \
    https://download.phytec.de/Software/Linux/Applications/Media/IMG_7942.JPG;name=image_pcb1 \
    https://download.phytec.de/Software/Linux/Applications/Media/IMG_8004.JPG;name=image_pcb2 \
    https://download.phytec.de/Software/Linux/Applications/Media/phytec_logo_medium.png;name=image_logo \
    file://${BPN}.service \
"
SRC_URI[image_pcb1.sha256sum]="8f5511608bbecd3d96c1ed4be9537ee4910fba138dfb5e5a464f1b3e4bbb41bc"
SRC_URI[image_pcb2.sha256sum]="bf9e383406ed573ce91ef6486d5c518eb8f4b49c3b7ef34d1a570fe7c3d15122"
SRC_URI[image_logo.sha256sum]="a496649e6df34649af8205b0cae64dd617e921a9d9c212e808682474b473df23"

SRCREV = "226e1decf971947896d48dc447a355a7eb6b7823"

PKGV = "${GITPKGVTAG}"
PV = "0.2.0+git${SRCPV}"

# Remove multimedia page for i.MX93 devices
SRC_URI:append:mx93-generic-bsp = " file://0001-resources-main-remove-multimedia-page.patch"

S = "${WORKDIR}/git"

inherit qt6-qmake systemd gitpkgv

PACKAGES =+ "${PN}-service ${PN}-images"
SYSTEMD_SERVICE:${PN}-service = "${BPN}.service"
SYSTEMD_PACKAGES = "${PN}-service"

DEPENDS = "packagegroup-qt6-essentials qtmultimedia"

do_install:append () {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/${BPN}.service ${D}${systemd_system_unitdir}

    # Images from qtphy repo
    install -d ${D}${datadir}/${BPN}/images
    for f in ${S}/resources/images/*.jpg; do \
        install -Dm 0644 $f ${D}${datadir}/${BPN}/images/
    done

    # Images from phytec download server
    for f in ${WORKDIR}/*.JPG ${WORKDIR}/*.png; do \
        install -Dm 0644 $f ${D}${datadir}/${BPN}/images/
    done
}

FILES:${PN}-service += " \
    ${systemd_system_unitdir}/${BPN}.service \
"

FILES:${PN}-images += " \
    ${datadir}/${BPN}/images/* \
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
