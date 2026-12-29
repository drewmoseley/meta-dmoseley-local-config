# meta-sunxi pins fifteenhex/xradio at a 2023 commit that does not build against kernel 6.18
# (del_timer_sync, from_timer and several mac80211 callbacks changed). Upstream master carries
# the fixes for 6.12 through 6.17. Drop this once meta-sunxi bumps its SRCREV.
SRCREV = "607322abfdff68ecead4464eccaa8e592b8c7efd"
