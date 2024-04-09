FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += " \
    file://qt6-linuxfb.sh \
    file://qtbase-fix-no-opengl-build.patch \
"

PACKAGECONFIG_GRAPHICS:imxpxp:remove = " gles2"
PACKAGECONFIG_GRAPHICS:imxpxp:append = " no-opengl linuxfb"

IMX_BACKEND = \
    "${@bb.utils.contains('DISTRO_FEATURES',   'wayland', 'wayland', \
        bb.utils.contains('DISTRO_FEATURES',       'x11',     'x11', \
        bb.utils.contains('PACKAGECONFIG_GRAPHICS', 'linuxfb', 'linuxfb', 'fb', d), d), d)}"
