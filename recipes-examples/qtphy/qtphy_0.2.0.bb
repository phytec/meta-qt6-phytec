require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "3f21f7520aed2331ca934af04b2f3b47b9395d1eacb070313913c226e84be61a"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
