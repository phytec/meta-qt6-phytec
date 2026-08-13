# WORKAROUND: Qt released 6.8.4 as opensource, but never pushed the qtgraphs
# release commit fc2cd195dfd553c9dae50f81c2879d4231bc5fd1 to the public
# code.qt.io repository, so do_fetch fails. Pin the head of the public 6.8
# maintenance branch (6.8.3 + fixes) instead. Drop this once Qt pushes the
# 6.8.4 release commit to the public repository.
SRCREV_qtgraphs = "535b3184ef0747eac38aaa7e0e83db8788253a9d"
