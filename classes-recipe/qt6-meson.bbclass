inherit meson pkgconfig

# Qt tools like rcc, moc and uic are located in /usr/libexec, instead of
# /usr/bin, which is not in PATH by default.
do_configure:prepend:class-target() {
    export PATH=$PATH:${STAGING_DIR_NATIVE}${libexecdir}
}

# Build Qt tools like rcc, moc and uic. The native variants are needed, as we
# are building on the host, not the target.
DEPENDS:prepend = "qttools-native qtbase-native "
