# Validates DMOSELEY_FEATURES, adds each feature to OVERRIDES and picks the network manager.

DMOSELEY_FEATURES = "dmoseley-networkd dmoseley-users dmoseley-dotfiles"
python() {
    # Add all possible dmoseley-local features here.
    # Each one will also define the same string in OVERRIDES.
    dmoseley_local_features = {
        'dmoseley-networkd',             # Use systemd-networkd
        'dmoseley-networkmanager',       # Use networkmanager
        'dmoseley-connman',              # Use connman
        'dmoseley-fastboot',             # Fastboot mode
        'dmoseley-passwordless',         # Disable all password based logins; assumes ssh key-based authentication
        'dmoseley-users',                # Extra users and passwords
        'dmoseley-dotfiles'              # Copy the build host's dotfiles into the image (needs them in $HOME)
    }

    # networkd is the default network manager; choosing connman or networkmanager replaces it.
    features = d.getVar('DMOSELEY_FEATURES').split()
    if 'dmoseley-networkd' in features and ('dmoseley-connman' in features or 'dmoseley-networkmanager' in features):
        features.remove('dmoseley-networkd')
        d.setVar('DMOSELEY_FEATURES', ' '.join(features))

    for feature in features:
        if feature.startswith("dmoseley-"):
            if feature not in dmoseley_local_features:
                bb.fatal("%s from DMOSELEY_FEATURES is not a valid local feature."
                         % feature)
            d.setVar('OVERRIDES:append', ':%s' % feature)

    numberOfNetworkManagersConfigured=0
    networkManagersConfigured=""
    for networkManager in [ "networkd", "networkmanager", "connman" ]:
        if bb.utils.contains('DMOSELEY_FEATURES', "dmoseley-" + networkManager, True, False, d):
            numberOfNetworkManagersConfigured += 1
            networkManagersConfigured += " " + networkManager
    if (numberOfNetworkManagersConfigured != 1):
        bb.fatal("Must specify exactly one network manager: %s." % networkManagersConfigured)
}
IMAGE_INSTALL:append:dmoseley-networkd = " wpa-supplicant "
IMAGE_INSTALL:append:dmoseley-connman = " connman connman-client connman-conf "
IMAGE_INSTALL:append:dmoseley-networkmanager = " networkmanager "
