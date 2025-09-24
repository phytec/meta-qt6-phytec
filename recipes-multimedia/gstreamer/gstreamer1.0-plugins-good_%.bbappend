QT6WAYLANDDEPENDS = "${@bb.utils.contains("DISTRO_FEATURES", "wayland", "qtwayland", "", d)}"

FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}:"
SRC_URI += "file://0001-qt6-remove-private-headers-in-dependency.patch"

PACKAGECONFIG[qt6] = "-Dqt6=enabled,-Dqt6=disabled,qtbase qtdeclarative qtbase-native qttools-native ${QT6WAYLANDDEPENDS}"

PACKAGECONFIG:append:mx8-nxp-bsp = " qt6"
PACKAGECONFIG:append:mx6-generic-bsp = " qt6"

# Workaround for the meson qt specific private_headers dependency argument.
# Meson itself constructs the include dir for the Qt6 private headers and adds an -I<dir> compiler
# option, which will then point to the host include dir, not the sysroot dir. Thus, these compiler
# options are needed as long as private_headers does not work and is removed.
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtCore/${QT_VERSION}/QtCore"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtGui/${QT_VERSION}/QtGui"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtQml/${QT_VERSION}/QtQml"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtQuick/${QT_VERSION}/QtQuick"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtCore/${QT_VERSION}"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtGui/${QT_VERSION}"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtQml/${QT_VERSION}"
CXXFLAGS += "-I${WORKDIR}/recipe-sysroot${includedir}/QtQuick/${QT_VERSION}"
