require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "8279b371ada55835829414a887ab95f96367b5eb"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.3.1+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
