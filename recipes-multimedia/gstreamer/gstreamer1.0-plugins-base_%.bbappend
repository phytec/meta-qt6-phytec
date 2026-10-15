# GLX is not supported on i.MX6 boards, the GPU stack here is EGL-only.
PACKAGECONFIG:remove:mx6-generic-bsp = "glx"
