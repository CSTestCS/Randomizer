# Randomizer

A small Windows app for building collections and pulling random entries from them with gacha-style reveal animations.

**Download:** [`dist/Randomizer.exe`](dist/Randomizer.exe) — a single portable file, no installer. Double-click to run.

**Android:** [`dist/Randomizer.apk`](dist/Randomizer.apk) — see [Installing on Android](#installing-on-android).

Requires Windows 10/11 with the Microsoft Edge WebView2 Runtime, which is already installed on nearly all Windows 10/11 machines. If it's missing, the app opens in your default browser instead.

## Using it

- **Collections → Categories → Entries.** Create a collection, add named categories to it, and add entries to each category. An entry needs a name and a rarity, and can have an image.
- **Organizing categories:** ▲ / ▼ move a category up or down. ⧉ copies a category's entries; then **📋 Paste** on any category (in any collection) adds them there, optionally skipping names that already exist, or **Paste as new category** creates a copy.
- **Rarity** sets how likely an entry is to be drawn. Default weights: Common 60, Uncommon 25, Rare 10, Legendary 4, Exotic 1. An entry's chance is its weight divided by the total weight of the entries in its category; each entry card shows its current chance. You can change the default weights under ⚙ Settings, and give a single collection its own weights with **⚖ Weights** in that collection.
- **Pulling**
  - **Results ranges:** both *Per category* and each category's *Results* take two numbers (from / to). Set them differently and each pull rolls a random amount in that range; the whole-collection pull rolls separately for each category.
  - **Pull entire collection** draws *Per category* results from every category, reveals them one at a time, then shows a results page.
  - **Pull** on a category draws however many *Results* you set for that category.
  - During a reveal: click / Space / Enter to reveal or go to the next result, **C** to claim, Esc to skip to the results page.
- **No repeats** stops an entry from being drawn more than once in the current session. Entries marked **♾ Permanent** (in the entry editor) are exempt: they can always be drawn again. Turning it on or off resets the list of drawn entries, and so does reopening the collection.
- **Claim** any result (during the reveal or on the results page) to keep it in the ★ Claimed panel while you keep pulling.
- **Sound** (⚙ Settings): master, build-up, reveal and star-ping volume sliders (master is also in the collection toolbar). Pick from 10 build-up sounds and 11 reveal sounds — each one scales up for rarer pulls — choose a different reveal sound per rarity, or use your own audio file (mp3, wav, ogg, m4a, …) for any of them. ▶ previews a sound.
- **Images** are downscaled when added (1024px for reveals, 320px thumbnails), so large HD images don't slow the app down. Images added with older versions are converted automatically on first launch.
- **Save session / Load session** stores the no-repeats setting, the list of drawn entries and your claimed results under a name, so you can pick up where you left off.

Data lives in `%APPDATA%\Randomizer` (`library.json`, `images\`, `sessions\`).

## Installing on Android

Works on Android 7.0 and newer.

1. Copy `Randomizer.apk` to the phone (download it, email it to yourself, or USB).
2. Open it from the Files / Downloads app. Android will ask to allow installs from that app — allow it once, then tap **Install**.
3. Google Play Protect may warn that the app is from an unknown developer — choose **Install anyway**.

The phone app keeps its own data on the phone (it doesn't sync with the PC version). Uninstalling the app deletes its collections. Installing a newer `Randomizer.apk` over the old one keeps your data. The phone's Back button closes dialogs, skips a pull, or returns to the collection list.

## Building

Requires Go 1.24+. Cross-compiles from any OS:

```bash
GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -trimpath -ldflags "-s -w -H windowsgui" -o dist/Randomizer.exe .
```

The exe's icon and version info come from `rsrc_windows_amd64.syso`, which `go build` picks up automatically. To change them, edit `winres/app.rc` / `winres/icon.ico` and run `winres/build.sh` (needs `llvm-windres` or MinGW `windres`).

On Linux/macOS, `go run .` starts the same UI at http://127.0.0.1:8765 for development.

Android APK (no Gradle; needs JDK 17+ and the Android SDK with `platforms;android-34` and `build-tools;35.0.0`):

```bash
ANDROID_HOME=~/android-sdk android/build.sh
```

The APK is signed with `android/release.keystore` (password `randomizer`). Keep using the same keystore so new builds install as updates over old ones.
