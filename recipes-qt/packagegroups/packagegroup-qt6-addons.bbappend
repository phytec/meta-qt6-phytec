# HACK: Drop qt3d & qtdatavis for i.MX93 since they cause Qt6 SDK build issues
RDEPENDS:${PN}:remove:mx93-generic-bsp = "qt3d"
RDEPENDS:${PN}:remove:mx93-generic-bsp = "qtdatavis3d"
