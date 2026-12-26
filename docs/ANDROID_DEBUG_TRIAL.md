# First Android Debug Trial — vivo Y19s

## Build identity

This is an internal, debug-signed Core Prototype APK, not a release build. It uses the Godot 4.3 Compatibility Renderer baseline and the temporary primitive garage/vehicle. The APK was built successfully in [GitHub Actions run #51895643100](https://github.com/merlinsmth/bengkel-live/actions/runs/51895643100) from commit `8c3d34f2c7cda44ef250783a6e4a6a41946781a1`. Download the `bengkel-live-android-debug-apk` artifact (ID `17891477885`, 14-day retention; expires 2027-01-09 04:19 UTC). It contains `BengkelLive-CorePrototype-debug.apk`. APK SHA-256: `55d85233c9396c3d7bb8323d7cff3cc8e04093c0ab1bfdf9a8a73b39e08010e8`.

No production signing key, credential, TikTok LIVE connection, backend, AI/TTS provider, or paid service is required. The CI signing keystore is generated ephemerally for that run; a later build may not update-install over an APK signed by a different run.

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

## Latest portrait APK

Use the build from [GitHub Actions run #51900201401](https://github.com/merlinsmth/bengkel-live/actions/runs/51900201401), validated from code commit `369bfb9031d63c1fba061a4b2ccfaba5ecec2b59`. Download artifact ID `17893104122` (`bengkel-live-android-debug-apk)); it contains `BengkelLive-CorePrototype-debug.apk`. APK SHA-256: `c8eb553c76376516baaeae930f8ee8a1f2e6f63b652c904734481dc5278ac956`.

Portrait route screenshots: [artifact ID `17893626581`](https://github.com/merlinsmth/bengkel-live/actions/runs/51900201401/artifacts/17893626581), containing approach, service, departure and exit frames. CI screenshots do not replace a physical-device trial.

## Trial sequence

1. Launch the app and wait for the garage scene and **BENGKEL LIVE | LOCAL SIMULATOR** panel.
2. Press **Simulate vehicle arrival** once.
3. Observe the entire lifecycle: vehicle enters from the rear/right route, reaches and stops at the service bay, performs the service beat, then leaves through the separate left/rear exit.
4. Confirm that the rear/right entrance, service bay, and separate left/rear exit are readable from the camera. Confirm that there is no public road directly in front of the garage.
5. Watch whether the camera or canopy hides the vehicle, especially while it passes the rear wall during exit. The known limitation is that the vehicle's lower silhouette is partly screened by the rear wall at the mid-exit camera angle.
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
