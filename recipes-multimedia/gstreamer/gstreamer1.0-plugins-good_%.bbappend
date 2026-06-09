QT6WAYLANDDEPENDS = "${@bb.utils.contains("DISTRO_FEATURES", "wayland", "qtwayland", "", d)}"

do_write_config:append() {
    cat >${WORKDIR}/meson-qt6.cross <<EOF
[binaries]
qmake = '${STAGING_BINDIR_NATIVE}/qmake'
moc = '${STAGING_DIR_NATIVE}/usr/libexec/moc'
rcc = '${STAGING_DIR_NATIVE}/usr/libexec/rcc'
uic = '${STAGING_DIR_NATIVE}/usr/libexec/uic'
lrelease = '${STAGING_BINDIR_NATIVE}/lrelease'
EOF
}

PACKAGECONFIG[qt6] = "-Dqt6=enabled,-Dqt6=disabled,qtbase qtdeclarative qtbase-native qttools-native ${QT6WAYLANDDEPENDS}"

PACKAGECONFIG:append:mx8-nxp-bsp = " qt6"
PACKAGECONFIG:append:mx6-generic-bsp = " qt6"

CXXFLAGS += " -I${WORKDIR}/recipe-sysroot${includedir}/QtGui/6.7.0/QtGui"
CXXFLAGS:mx8mp-nxp-bsp += " -I${WORKDIR}/recipe-sysroot${includedir}/QtGui/6.8.3/QtGui"

MESON_CROSS_FILE:class-target:append = "${@bb.utils.contains('PACKAGECONFIG', 'qt6', ' --cross ${WORKDIR}/meson-qt6.cross', '', d)}"
