require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "9c3d0859b4fd79d1fff23a8093626329708719fe"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.2.1+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
