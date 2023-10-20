require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "34506c12ea364b430a38d0375693a016b03e2cafb7c570e632b3baa1f549d023"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
