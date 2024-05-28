require qtphy.inc

SRC_URI = "https://github.com/phytec/${BPN}/releases/download/${PV}/${BPN}-${PV}.tar.gz"
SRC_URI[sha256sum] = "4ae93a7e5dd3a89cf768739b770c273ac5770f2a45da99ee65d0c75323447c16"

UPSTREAM_CHECK_URI = "https://github.com/phytec/qtphy/releases"
