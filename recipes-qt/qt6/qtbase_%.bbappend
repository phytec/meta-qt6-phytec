# The string 'gl' is in PACKAGECONFIG because "opengl" is in ampliphy's
# DISTRO_FEATURES. Since our boards only support egl/gles2 and not the full
# opengl, we have to disable gl and enable gles2 by hand here.
PACKAGECONFIG_GRAPHICS:am62xx = "gles2 eglfs gbm kms"
PACKAGECONFIG_GRAPHICS:am62axx = "gles2 eglfs gbm kms"
PACKAGECONFIG_GRAPHICS:j721s2 = "gles2 eglfs gbm kms"
PACKAGECONFIG_GRAPHICS:j722s = "gles2 eglfs gbm kms"
PACKAGECONFIG_GRAPHICS:mx91-generic-bsp = "gbm kms"
PACKAGECONFIG_GRAPHICS:mx93-generic-bsp = "gbm kms"
