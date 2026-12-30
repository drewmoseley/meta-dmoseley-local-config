# meta-dmoseley-local-config

Drew Moseley's personal Yocto customizations: network setup, per-board tweaks and a
set of packages I want in every test image. Not meant to be generic and not
intended for upstream. Branch `wrynose` targets the Yocto 6.0 LTS release.

Used by [yocto-kas-community](https://github.com/drewmoseley/yocto-kas-community)
(Kas configs for the wrynose community test tree). Its `riscv` overlay (Milk-V Duo)
is the only overlay that pulls this layer in.

## Dependencies

Required: `openembedded-layer` (`meta-oe` from meta-openembedded). OE-core is assumed.

Optional, through `dynamic-layers/`; each part applies only when its layer is present:
`meta-python`, `meta-networking`, `meta-multimedia`, `meta-raspberrypi`, `meta-intel`,
`meta-ti-bsp`, `meta-riscv`, `meta-virtualization` and `meta-chromium`.

The bundled `conf/distro/dmoseley-distro.conf` also requires `meta-poky` (from the `meta-yocto` repository, which provides `conf/distro/poky.conf`).
With a different distro, use the class directly (below).

## How it is switched on

Listing the layer in `bblayers.conf` changes nothing by itself. The bbappends apply
only when the `dmoseley-setup` class is inherited, which adds a `dmoseley-setup`
entry to `OVERRIDES`. Either:

* set `DISTRO = "dmoseley-distro"` (Poky based; it inherits the class), or
* add `INHERIT += "dmoseley-setup"` to `local.conf` (what the Kas `riscv` overlay does).

A few machine-scoped settings in `conf/layer.conf` (Milk-V Duo) apply either way.

## What the setup does

* systemd is the only init system (`INIT_MANAGER = "systemd"` in the distro).
* Wifi is always enabled in `DISTRO_FEATURES`, with per-machine firmware.
* My lab network is built in: `caribbean-Lab.config`, `caribbean-Lab.nmconnection` and
  `wpa_supplicant-dmoseley-lab.conf`. They are not in this repo. They are read from
  `~/SyncThing/local` on the build host, which must contain them.
* Every image gets a fixed package set (strace, nano, parted, docker, packagegroup-base and so on),
  `package-management` and a `/etc/yocto-dmoseley-release` file.
* Per-board settings for Raspberry Pi, Intel (`intel-corei7-64`), BeagleBone, Beagle Play,
  Milk-V Duo and others live in `classes/dmoseley-hardware.bbclass` and the bbappends.

## Classes

* `dmoseley-setup`: entry point; the `OVERRIDES` gate and the qemu override. Inherits the four below.
* `dmoseley-features`: validates `DMOSELEY_FEATURES` and picks the network manager.
* `dmoseley-hardware`: wifi firmware per machine, RPi and Intel console and boot settings, splash.
* `dmoseley-image`: common packages, image types, package feed, release file.
* `dmoseley-users`: extra users, password hash, the `dmoseley-files` and (opt-in) `dmoseley-homefiles` recipes.

`dmoseley-grub-efi-impl` is used by the `grub-efi` bbappend.

## DMOSELEY_FEATURES

Set in `local.conf`. The default is `dmoseley-networkd dmoseley-users dmoseley-dotfiles`. Unknown
`dmoseley-*` names fail the parse.

| Feature | Effect |
|---|---|
| `dmoseley-networkd` | systemd-networkd and wpa-supplicant. Default network manager. |
| `dmoseley-networkmanager` | NetworkManager instead of networkd. |
| `dmoseley-connman` | ConnMan instead of networkd. |
| `dmoseley-fastboot` | Quiet boot, splash, no VT console. |
| `dmoseley-passwordless` | No password logins; assumes ssh keys. |
| `dmoseley-users` | The `dmoseley` user (uid 1000), its ssh `authorized_keys` and the password hash for it and root. Builds on any host. |
| `dmoseley-dotfiles` | Copies dotfiles and two scripts from the build host's `$HOME` into `/home/dmoseley` (the `dmoseley-homefiles` recipe; the recipe name cannot match the feature name, because a recipe name that is in `OVERRIDES` fails QA). Remove it for builds on a host that lacks them. |

Choosing `dmoseley-networkmanager` or `dmoseley-connman` drops `dmoseley-networkd`
automatically. Exactly one network manager must remain.

Other variables: `DMOSELEY_LAB_SERVER` (host for fluent-bit and the docker registry, default is my lab server; `FLEET_SERVER_URI` overrides it for fluent-bit), `DMOSELEY_DISPLAY_RESOLUTION` (per-machine default), `WIFI_IFACE` (default
`wlan0`), `PACKAGE_FEED_URIS` (default is a LAN address of mine, override it) and
`GRUB_SPLASH_IMAGE_FILE`.

## Known limits

* The `dmoseley-users` password hash is committed here. Test images only.
* The wrynose port has been parse-checked on beaglebone, raspberrypi4-64, intel-corei7-64 and
  milkv-duo. Builds and boots are tracked in the Kas repository, not here.
* Not for production or shipped images.

## Maintainer

Drew Moseley `<drew at moseleynet.net>`
