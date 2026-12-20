# Turkcell T40 TWRP tree (unbuilt, untested)

Build (host: Ubuntu 14.04 Docker as in the AOSP tree, JDK 7/8 depending on branch):
```
repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-5.1   # or twrp-4.4 for a smaller/older TWRP
repo sync -c -j4
mkdir -p device/zte && cp -r t40-twrp-tree device/zte/t40
source build/envsetup.sh && lunch omni_t40-eng && mka recoveryimage
```
Output: out/target/product/t40/recovery.img - must be <= 16,777,216 bytes (p16 is 16 MiB).

Verified from your OTA: 480x800 screen, RGBA8888 framebuffer, lcd-backlight sysfs path, ext4/vfat/FUSE in kernel, Synaptics + Focaltech touch drivers, partition numbers.
Guessed (check on first boot): pixel format (RGBX_8888), adb in recovery (USB ids 19D2:0249 come from the stock rc).
Never flash EMMCBOOT/OEMSBL/qcsbl. Back up p8 (boot), p16 (recovery), p12, p14 first.

## GitHub Actions
1. Create a new GitHub repo and push the contents of this folder to its root (keep the `.github` folder).
2. Actions tab -> "Build T40 TWRP" -> Run workflow -> pick `twrp-4.4` (try first) or `twrp-5.1`.
3. Download `recovery.img` from the run's Artifacts. If it fails, download the build-log artifact.
The workflow is untested; the first run may need fixes.
Note: the job runs on GitHub's ubuntu-22.04 runner and builds inside an ubuntu:14.04 Docker container
(GitHub no longer offers 14.04/16.04 runners, but the container works on any runner).
