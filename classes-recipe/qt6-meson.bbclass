inherit meson pkgconfig

# Build Qt tools like rcc, moc and uic. The native variants are needed, as we
# are building on the host, not the target.
DEPENDS:prepend = "qttools-native qtbase-native "
