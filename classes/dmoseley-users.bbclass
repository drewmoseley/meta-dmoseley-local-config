# Extra users and passwords (the dmoseley-users feature).

inherit extrausers
PASSWD:dmoseley-users = "\$5\$4/wE9jXZFsGpfAnm\$WbyvhYsSMQZ0LK/33Zg6fE4muwUNG2n2pzuHuIsrAV0"
EXTRA_USERS_PARAMS:dmoseley-users = "\
    usermod -p '${PASSWD}' -G docker,dialout dmoseley; \
    usermod -p '${PASSWD}' root; \
    "
IMAGE_INSTALL:append:dmoseley-users = " dmoseley-files "

IMAGE_INSTALL:append:dmoseley-dotfiles = " dmoseley-homefiles "
