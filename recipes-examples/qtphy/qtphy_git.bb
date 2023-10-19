require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "ce17af359e9f65ca9ef25d1d1ba12b573a719d88"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.2.0+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
