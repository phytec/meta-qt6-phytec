do_write_config:append() {
    cat >${WORKDIR}/meson-qt6.cross <<EOF
[binaries]
qmake = '${STAGING_BINDIR_NATIVE}/qmake'
moc = '${STAGING_DIR_NATIVE}/usr/libexec/moc'
rcc = '${STAGING_DIR_NATIVE}/usr/libexec/rcc'
uic = '${STAGING_DIR_NATIVE}/usr/libexec/uic'
lrelease = '${STAGING_BINDIR_NATIVE}/lrelease'
EOF
}

PACKAGECONFIG:append:mx8-nxp-bsp = " qt6"
PACKAGECONFIG:append:mx6-generic-bsp = " qt6"

MESON_CROSS_FILE:class-target:append = "${@bb.utils.contains('PACKAGECONFIG', 'qt6', ' --cross ${WORKDIR}/meson-qt6.cross', '', d)}"

do_configure:prepend() {
    qt6_priv_args=""
    for qt6mod in Core Gui Qml Quick; do
        for vdir in ${STAGING_INCDIR}/Qt${qt6mod}/*; do
            [ -d "${vdir}/Qt${qt6mod}/private" ] || continue
            # both dirs are needed: private headers use both
            # <QtGui/private/qrhi_p.h> (resolved against $vdir) and
            # relative internal includes like <rhi/qrhi.h> (resolved
            # against $vdir/Qt<module>)
            qt6_priv_args="${qt6_priv_args}'-I${vdir}', '-I${vdir}/Qt${qt6mod}', "
        done
    done
    if [ -n "${qt6_priv_args}" ]; then
        sed -i "s|cpp_args = \[|cpp_args = [${qt6_priv_args}|" ${WORKDIR}/meson.cross
    fi
}
