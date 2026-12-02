# OE ships RuntimeMaxUse=64M, which is larger than the Milk-V Duo's entire 64 MB
# of RAM, so systemd-journald fails with ENOSPC on every start.  Cap the runtime
# journal.
do_install:append:milkv-duo() {
    conf=${D}${systemd_unitdir}/journald.conf.d/00-${PN}.conf
    sed -i 's/^RuntimeMaxUse=.*/RuntimeMaxUse=2M/' $conf
    echo "RuntimeMaxFileSize=512K" >> $conf
}
