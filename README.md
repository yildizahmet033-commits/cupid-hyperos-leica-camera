# HyperOS Leica Camera for Xiaomi 12 (cupid)

HyperOS Camera 6.2 with the Leica styles, as a root module for AOSP based ROMs on cupid.

**This is a beta.** The module was tested on one Xiaomi 12 with Lunaris (Android 16) and KernelSU-Next:
the camera opens, and photo, portrait and 4K 60 fps video work. The same camera app also runs on another
Xiaomi 12, built into an Evolution X (Android 17) ROM. Make a backup first, and please report what works
and what does not.

[Türkçe](README.tr.md)

## What was seen working in the Evolution X build

- Photo and video, with correct colors
- Night mode
- Portrait, front and rear, with background blur in the saved photo (tested on the build before the
  new animations)
- Leica watermark
- New animations: the camera opens with shutter blades, photos and videos fly into the gallery icon

## Requirements

- Xiaomi 12 (cupid). The installer stops on other devices.
- An AOSP based ROM on Android 16 or 17. The module was tested on Android 16 only.
- KernelSU or a KernelSU based root manager. Magisk and APatch were not tested.

## Install

1. If your ROM already has a Xiaomi camera that you updated yourself, open
   Settings > Apps > Camera > menu > Uninstall updates.
2. Remove any other Xiaomi or Leica camera module and reboot.
3. Download the zip from [Releases](../../releases), install it in your root manager and reboot.

To go back, remove the module and reboot. If the phone does not start, boot into safe mode or use your
root manager's recovery option to disable modules.

### The camera closes right after opening

Your root manager may be hiding the module files from the camera. In KernelSU open the Superuser tab,
show system apps and tap Camera. Keep root off, choose **Custom**, turn off **Umount modules** and reboot.
This was needed on the test phone.

## Known issues

- The first time the camera opens, the shutter blades may not appear and the preview can be white for
  a moment.
- The shutter blades on capture only appear in Photo mode.
- If the front camera preview turns green with Beautify on, turn off any custom Adreno GPU driver module and
  reboot. This fixed it on the test phone.
- If red and blue are swapped in photos, your ROM is probably missing a camera color fix. Please report it.

## Reporting a problem

Right after the problem happens, press the module's **Action** button in the root manager. It saves
`Download/leica-cupid-log.txt`. Read it, then attach it to a new [issue](../../issues) with your ROM
name, Android version and what you did.

HyperOS Camera and its libraries belong to Xiaomi. Not affiliated with Xiaomi. Use at your own risk.
