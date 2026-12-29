# libcamera-apps (rpicam-apps) 1.9.0 does not compile against libcamera 0.8 (std::string_view
# conversions in core/options.cpp and core/rpicam_app.cpp). Build rpicam-apps 1.15.0 instead, the
# same change as meta-raspberrypi PR #1683 (https://github.com/agherzan/meta-raspberrypi/pull/1683).
# The package version still reads 1.9.0 because the recipe file name is unchanged.
# Delete this file once that PR is merged: the recipe is renamed to 1.15.0, and bitbake then
# reports this bbappend as dangling.
SRCREV = "213ea42f359dc77e5dd7a74db588c2166a1635d1"

# Both patches are obsolete in 1.15.0 (dropped by the same PR).
SRC_URI:remove = "file://0001-utils-version.py-use-usr-bin-env-in-shebang.patch"
SRC_URI:remove = "file://add-missing-header.patch"
