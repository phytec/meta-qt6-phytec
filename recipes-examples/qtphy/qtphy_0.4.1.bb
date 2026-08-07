require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "2de9c7f2dde0d3ea30c217268de6f45ae0ffc3984d9b27fc3ee0db076b406d32"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
