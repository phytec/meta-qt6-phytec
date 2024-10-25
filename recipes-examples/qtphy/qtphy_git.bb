require qtphy.inc

SRC_URI = "git://github.com/phytec/qtphy;branch=main;protocol=https"
SRCREV = "b2a453f206b455aeffcfc2e09966e6f3134b4538"

UPSTREAM_CHECK_COMMITS = "1"

PV = "0.3.2+git${SRCPV}"
S = "${WORKDIR}/git"

DEFAULT_PREFERENCE = "-1"
