# First Android Debug Trial — vivo Y19s

## Build identity

This is an internal, debug-signed Core Prototype APK, not a release build. It uses Godot 4.3 and the Compatibility Renderer baseline.

Latest source commit: 405f45c78d364996512781f909e6d67b07d492aa.
Successful build: https://github.com/merlinsmth/bengkel-live/actions/runs/51902873206
- APK artifact: bengkel-live-android-debug-apk, ID 17894432489.
- APK file: BengkelLive-CorePrototype-debug.apk.
- SHA-256: f6b95f9c23c97ab63456d9d7c1782246e23927fec31c17867919e0d6e067f19f.
- Artifact expiry: 2027-01-09 05:29 UTC.

The CI signing key is generated ephemerally for each run. A later build may not update-install over an APK signed by a different run. No production signing key, credential, TikTok LIVE connection, backend, AI/TTS provider, or paid service is required.
## Download and install

1. Open [workflow run #51895643100](https://github.com/merlinsmth/bengkel-live/actions/runs/51895643100) for PR #2.
2. In **Artifacts**, download `bengkel-live-android-debug-apk` (artifact ID `17891477885`) and extract the ZIP. It contains `BengkelLive-CorePrototype-debug.apk`.
3. Transfer the APK to the vivo Y19s (USB file transfer, or download it directly from GitHub Actions on the phone).
4. Open the APK using Files. If Android blocks the installation, allow **Install unknown apps** for the app used to open the APK, then retry. Revoke that permission after the trial if desired.
5. Install and launch **BENGKEL LIVE Prototype**.

If Android reports an update/signature conflict, uninstall the previous prototype APK first, then install this one. Debug builds from separate CI runs can have different temporary signing keys; this is expected. This package is a test-only identity: `com.bengkel.live.prototype`.

Optional USB install from a computer with Android Platform-Tools:
```sh
adb install BengkelLive-CorePrototype-debug.apk
```
For a signature conflict:
```sh
adb uninstall com.bengkel.live.prototype
adb install BengkelLive-CorePrototype-debug.apk
```

## Portrait display check

The build requests portrait orientation in both project settings and Android export preset. The intended viewport is 720 × 1280 (9:16). This is configuration evidence, not physical-device proof; verify that the vivo Y19s launches in portrait, rotates as expected, and keeps the garage, simulator controls and vehicle route visible. Record the actual display resolution and Android version rather than assuming them.

## Latest interior-layout build and screenshots

Use the APK from Actions run #51902873206, source commit 405f45c78d364996512781f909e6d67b07d492aa. Download artifact ID 17894432489 and extract BengkelLive-CorePrototype-debug.apk.

Matching portrait inspection screenshots are in artifact ID 17893633495: full interior with vehicle, vehicle approach, service bay, forward departure, and separate left/rear side exit.
## Trial sequence

1. Launch the app and wait for the garage scene and **BENGKEL LIVE | LOCAL SIMULATOR** panel.
2. Press **Simulate vehicle arrival** once.
3. Observe the entire lifecycle: vehicle enters from the rear/right entrance, reaches and stops at the service bay, performs the service beat, then continues forward through the separate left/rear exit to the side/rear circulation lane.
4. Confirm that the rear/right entrance, service bay, and separate left/rear exit are readable from the camera. Confirm that there is no public road directly in front of the garage.
5. Check that the vehicle remains readable while approaching, servicing and departing. CI screenshots show the revised route through the separate left/rear opening; verify the same visibility on the physical device.
6. Optionally press **Simulate vehicle arrival** again after the first vehicle completes to observe another lifecycle. The duplicate and invalid-event buttons are optional local tests; they do not connect to any external service.
7. Observe crashes, freezes, unexpected exits, touch/input problems, heat buildup, fanless-device warmth, and perceived responsiveness during repeated trials. Record the device condition and observations; do not apply invented FPS, memory, temperature, or pass/fail thresholds.

## Evidence to record

- Date/time and APK artifact/run ID.
- Device exact model/variant, Android version/build, chipset/GPU, display resolution, and available storage; mark unknown fields **NOT VERIFIED**.
- Battery level, power mode, thermal condition, and whether battery saver/game mode is enabled.
- Whether install, launch, simulator input, entry, service, and exit worked.
- Camera/route visibility, crashes/freezes, heat, and perceived performance.
- Screenshots or a short recording where useful. Do not include private data or credentials.

## What this trial does not establish

- This is not a production/release APK and is not intended for Play Store distribution.
- A successful CI export does not prove the APK has been installed or tested on the vivo Y19s.
- Physical vivo Y19s validation remains **NOT DONE** until the Owner performs and records the trial.
- Compatibility-vs-Mobile renderer comparison remains **NOT DONE**. This build uses Compatibility Renderer only; no renderer choice is finalized.
