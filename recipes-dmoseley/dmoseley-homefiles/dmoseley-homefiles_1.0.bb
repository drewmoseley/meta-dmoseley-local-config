SUMMARY = "Copy the build host user's dotfiles into the dmoseley home directory"
DESCRIPTION = "Opt-in through the dmoseley-dotfiles feature.  Reads files from the build host's $HOME, so it only builds on a host that has them."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

# The dmoseley user (uid 1000) comes from dmoseley-files.
RDEPENDS:${PN} = "dmoseley-files bash sed coreutils perl"

do_install() {
	install -d ${D}/home/dmoseley/SyncThing/mackup/bin
	install -d ${D}/home/dmoseley/.config

	cp ~/.aliases ~/.bash_functions ~/.bashrc ~/.bash_profile ~/.profile ${D}/home/dmoseley/
	cp ~/.config/starship.toml ${D}/home/dmoseley/.config/
	for script in path_fix.pl find-ssh-key.sh; do
		install -m 0755 ~/SyncThing/mackup/bin/$script ${D}/home/dmoseley/SyncThing/mackup/bin/
	done
	chown -R 1000:1000 ${D}/home/dmoseley
}

FILES:${PN} = " \
    /home/dmoseley/.aliases \
    /home/dmoseley/.bash_functions \
    /home/dmoseley/.bashrc \
    /home/dmoseley/.bash_profile \
    /home/dmoseley/.profile \
    /home/dmoseley/.config \
    /home/dmoseley/SyncThing \
"
