require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "6ba3985351d721997dfe3916ebd51ee4d8295a67791b44721029dfbf3599c163"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
