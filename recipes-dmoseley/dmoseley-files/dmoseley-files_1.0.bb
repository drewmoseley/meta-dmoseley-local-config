SUMMARY = "Copy arbitrary user files to the dmoseley target image"
DESCRIPTION = "This recipe copies user-defined files from the build host into the image."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit useradd

USERADD_PACKAGES = "${PN}"
USERADD_PARAM:${PN} = "-u 1000 -g 1000 -m -d /home/dmoseley dmoseley"
GROUPADD_PARAM:${PN} = "-g 1000 dmoseley"

RDEPENDS:${PN} = "bash sed coreutils udev-extraconf perl"

SRC_URI = " \
    file://authorized_keys \
    "

do_install() {
	install -d ${D}/home/dmoseley/SyncThing/mackup/bin
	install -d ${D}/home/dmoseley/.config

	cp ~/.aliases ~/.bash_functions ~/.bashrc ~/.bash_profile ~/.profile ${D}/home/dmoseley/
	cp ~/.config/starship.toml ${D}/home/dmoseley/.config/
	for script in path_fix.pl find-ssh-key.sh; do
		install -m 0755 ~/SyncThing/mackup/bin/$script ${D}/home/dmoseley/SyncThing/mackup/bin/
	done
	install -d -m 700 ${D}/home/dmoseley/.ssh
	install -m 600 ${UNPACKDIR}/authorized_keys ${D}/home/dmoseley/.ssh/authorized_keys
	chown -R 1000:1000 ${D}/home/dmoseley
}

FILES:${PN} = "/home/dmoseley"
