require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "16ddff7ee1fe0768d237482a9296cf0521bb57eb54ae9ab3d51b73fb1dfc4dee"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
