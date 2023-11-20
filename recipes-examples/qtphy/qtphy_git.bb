require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "bede133e52c2b65f555d7065299234509544cf35"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.3.0+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
