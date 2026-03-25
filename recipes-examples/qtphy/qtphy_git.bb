require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "73b83d205b382e115c807bc90d9621ae4036b6be"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.4.0+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
