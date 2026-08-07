require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "5f2bc37725d0f4970973156874afeb796c018185"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.4.1+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
