# The string 'gl' is in PACKAGECONFIG because "opengl" is in ampliphy's
# DISTRO_FEATURES. Since our boards only support egl/gles2 and not the full
# opengl, we have to disable gl and enable gles2 by hand here.

# Copy of PACKAGECONFIG_GRAPHICS without gl-option
GRAPHICS_NO_X11 = "\
    ${@bb.utils.filter('DISTRO_FEATURES', 'vulkan', d)} \
    ${@bb.utils.filter('DISTRO_FEATURES', 'wayland', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'xcb', '', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'opengl', 'kms gbm gles2 eglfs', 'no-opengl', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'directfb', 'directfb', '', d)} \
    linuxfb \
"

PACKAGECONFIG_GRAPHICS:am57xx = "${GRAPHICS_NO_X11}"
PACKAGECONFIG_GRAPHICS:am62xx = "${GRAPHICS_NO_X11}"
PACKAGECONFIG_GRAPHICS:am62axx = "${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'xcb', '', d)} wayland no-opengl linuxfb"
PACKAGECONFIG_GRAPHICS:am62lxx = "${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'xcb', '', d)} wayland no-opengl linuxfb"
PACKAGECONFIG_GRAPHICS:j721s2 = "${GRAPHICS_NO_X11}"
PACKAGECONFIG_GRAPHICS:j722s = "${GRAPHICS_NO_X11}"
PACKAGECONFIG_GRAPHICS:append:mx8m-generic-bsp = " ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'xcb', '', d)}"
PACKAGECONFIG_GRAPHICS:mx91-generic-bsp = "gbm kms"
PACKAGECONFIG_GRAPHICS:mx93-generic-bsp = "gbm kms"
