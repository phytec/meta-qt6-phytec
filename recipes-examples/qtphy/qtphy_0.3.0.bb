require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "91376fbc9c354f293ab53c6fcb41ae17c3f4d74da1f42591a6488d4106572399"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
