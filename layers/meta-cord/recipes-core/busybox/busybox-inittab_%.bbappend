# Use TERM=vt220 on serial consoles instead of agetty's default vt102,
# which doesn't support the Delete key, and not having the Delete key
# is annoying
do_install:append() {
    sed -i -e '/ttyrun/ s|$| vt220|' ${D}${sysconfdir}/inittab
}
