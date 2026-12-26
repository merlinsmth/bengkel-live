# First Playable Garage — implementation notes

## Scope implemented

- Godot 4 project foundation with GDScript and Compatibility Renderer baseline.
- Runtime-built primitive garage environment and elevated three-quarter camera.
- Rear/right-side entrance, service bay, separate left-side exit, and public road behind the garage (not in the foreground).
- One placeholder vehicle lifecycle: `waiting -> entering -> servicing -> leaving -> completed`.
- Canonical `vehicle_arrival` envelope validation with `source=simulation`.
- Normal-event FIFO and duplicate `event_id` protection before FIFO admission.
- Invalid and duplicate submissions do not create a vehicle or alter the scene.
- Direct active-lifecycle failure path, session invalidation, idempotent cleanup, and terminal-state protection.

## Authorization and scope boundaries

BL-046 (2026-12-26) explicitly lifted the Phase 1 HOLD and authorized incremental implementation of the approved Core Prototype. Historical BL-040 remains preserved in `DECISION_LOG.md`; BL-046 does not expand the approved scope.

- Waiting-state cancellation is not implemented because P1-06 leaves it PENDING.
- No queue capacity, overflow policy, priority, TTL, dedup eviction, retry, timeout, persistence, or cross-session replay policy is introduced.
- Duplicate IDs are tracked only for the lifetime of the running prototype process. No cross-session guarantee is claimed.
- The local simulator accepts only `vehicle_arrival` from `simulation` for this milestone.
- No TikTok LIVE, gifts, chat moderation, supporter features, production AI/TTS, backend, paid service, or deployment code is present.
- Android export/device testing and renderer comparison are separate validations; desktop CI does not claim them.
- Android build packaging enables the Godot ETC2/ASTC texture-import variant so the Compatibility Renderer Android target has its required mobile texture format. This is a platform export/import setting, not a final renderer selection.

## Lifecycle test coverage

`tests/run_tests.gd` covers:
- Actual normal route tween, service timer, departure tween, completed state, and cleanup callback (test-only time scaling is used to shorten the wait; production timings are unchanged).
- Failure from each active state: entering, servicing, and leaving.
- Session invalidation and exactly-once lifecycle cleanup on normal completion and failure.
- Dispatch of the next accepted FIFO event after active lifecycle failure cleanup.
- Existing envelope validation, duplicate protection, reserved-source rejection, and FIFO ordering.

Waiting-state cancellation is intentionally not tested or implemented because its policy remains PENDING.

## Godot runtime validation and Android debug export

GitHub Actions workflow: `.github/workflows/godot-validation.yml`.

The workflow installs Godot 4.3.0 and records the exact runtime version. Desktop validation evidence:
- Run [#51892728833](https://github.com/merlinsmth/bengkel-live/actions/runs/51892728833), SUCCESS, on commit `f17e3fd05f5675ea927c8f5c39c868b02773a549`.
- Final combined validation and Android export run [#51895643100](https://github.com/merlinsmth/bengkel-live/actions/runs/51895643100), SUCCESS, on commit `8c3d34f2c7cda44ef250783a6e4a6a41946781a1`.
- Godot runtime: `4.3.stable.official.77dcf97d8`.
- Project parse/import, main-scene launch, headless core/lifecycle tests, and route-frame capture all completed successfully in run #51895643100.

The Android debug export job in run #51895643100 completed successfully:
- JDK: Eclipse Temurin OpenJDK 17.
- Matching Godot 4.3 stable Android export templates.
- Android SDK Platform 34, Build-Tools 34.0.0, Platform-Tools, NDK 23.2.8568313, CMake 3.10.2.4988404, and Android Command-line Tools.
- Debug APK export exit code: `0`; APK signature verification completed.
- APK SHA-256: `55d85233c9396c3d7bb8323d7cff3cc8e04093c0ab1bfdf9a8a73b39e08010e8`.
- Artifact: `bengkel-live-android-debug-apk`, ID `17891477885`, available until 2027-01-09 04:19 UTC.

The APK is a debug-only Core Prototype build. Its signing key is generated ephemerally in CI; it is not a release signing identity. Physical vivo Y19s installation/trial remains NOT DONE. Compatibility-vs-Mobile renderer comparison remains NOT DONE.

## Route and geometry inspection

The scene code defines:
- Rear/right entry lane centered at `x=5.1`, with entry point `(5.1, 0.12, -9.0)`.
- Service bay centered at `(0, 0.12, 0)`.
- Separate left exit lane centered at `x=-5.1`, with exit point `(-5.1, 0.12, -9.0)`.
- Rear public road centered at `z=-12.0`; there is no public-road mesh in front of the garage.

The rear-wall center segment is 3.0 units wide. The two side segments are each 2.0 units wide and positioned to meet the side walls, leaving 4.5-unit clear rear openings for the vehicle routes. Runtime inspection exposed that the camera look-at call originally ran before the camera entered the scene tree; it now runs after adding the camera. The camera was lowered to y=6.5 to prevent the canopy from hiding vehicles under the roof. CI screenshot inspection confirms the rear/right entrance, service bay, separate left/rear exit, and no public road directly in front. The known visual limitation remains: the vehicle's lower silhouette is partly screened by the rear wall at the mid-exit camera angle, although the route is open.

Android export/device validation on the physical vivo Y19s remains NOT DONE until the Owner installs and exercises the APK. Compatibility-vs-Mobile renderer comparison also remains NOT DONE; no final renderer is selected.

## Portrait composition and vehicle route correction

- Godot viewport and desktop window overrides now use a 720 × 1280 portrait design canvas; stretch mode remains `canvas_items` with `expand` aspect handling. This preserves 3D object proportions while allowing 2D UI to adapt to available portrait space.
- Android export preset explicitly requests portrait orientation (`screen/orientation=1`); project handheld orientation is also portrait. A landscape recording's dimensions alone are not treated as proof of the device's runtime orientation.
- Camera reframed for portrait: elevated three-quarter view, position `(10.5, 17.5, 23.0)`, target `(0, 1.35, -1.9)`, FOV 42°. Camera elevation clears the canopy front edge on the sightline into the service bay. This is a geometry-aware first pass, not a measured final framing for every handset aspect ratio.
- Garage width and service-bay footprint were reduced proportionally; canopy raised; center camera-facing canopy post removed while retaining side posts, side walls, rear wall segments, roof and separate rear/side lanes. This opens the service-bay sightline without turning the workshop into an empty platform.
- Vehicle now follows a two-bend approach and two-bend departure. It turns to align its local forward axis (negative Z) with each segment using eased yaw tweens. Vehicle state transitions, service beat, failure cleanup, session invalidation and event/FIFO architecture are unchanged.
- CI route capture now saves portrait approach, service, departure and exit frames under the `garage-route-inspection` artifact. The capture runs in the desktop software-rendered CI viewport; it does not prove Android hardware display behavior.
- Physical vivo Y19s portrait orientation, touch layout, safe areas, and composition across device aspect ratios remain NOT VERIFIED until a device trial is recorded. No final art, final renderer, TikTok UI, gifts or production integration were added.

## Latest portrait validation evidence

Exact code commit validated: `369bfb9031d63c1fba061a4b2ccfaba5ecec2b59`.

- GitHub Actions run [#51900201401](https://github.com/merlinsmth/bengkel-live/actions/runs/51900201401): SUCCESS on the exact code commit. Desktop validation and Android debug export jobs both succeeded.
- Godot runtime: `4.3.stable.official.77dcf97d8`.
- Exact commands and results:
  - `godot --headless --audio-driver Dummy --path . --editor --quit` — parse/import exit 0.
  - `xvfb-run -a godot --audio-driver Dummy --path . --quit-after 10` — main scene launch exit 0.
  - `godot --headless --audio-driver Dummy --path . --script res://tests/run_tests.gd` — exit 0; all core/lifecycle tests passed.
  - `xvfb-run -a godot --audio-driver Dummy --path . --script res://tests/capture_garage_frame.gd` — exit 0; portrait approach, service, departure and exit frames captured.
- Android export: `ANDROID_DEBUG_EXPORT_EXIT_CODE=0`; APK identified as Android package. `apksigner verify --verbose` confirmed v1, v2 and v3 signature schemes.
- APK SHA-256: `c8eb553c76376516baaeae930f8ee8a1f2e6f63b652c904734481dc5278ac956`.
- APK artifact [bengkel-live-android-debug-apk](https://github.com/merlinsmth/bengkel-live/actions/runs/51900201401/artifacts/17893104122), ID `17893104122`, expires 2027-01-09 05:02 UTC.
- Portrait screenshot artifact [garage-route-inspection](https://github.com/merlinsmth/bengkel-live/actions/runs/51900201401/artifacts/17893626581), ID `17893626581`, includes four route frames; expires 2027-01-09 05:02 UTC.
- CI screenshot uses Mesa llvmpipe software rendering. It validates the desktop CI capture path, not Android GPU appearance or physical device orientation.
- vivo Y19s physical validation, actual device resolution, touch/safe-area behavior and Compatibility-vs-Mobile renderer comparison remain NOT DONE.

## Interior camera and coordinated garage layout redesign — 2026-12-26

Latest validated source commit: 405f45c78d364996512781f909e6d67b07d492aa.

### Building and camera
- Garage footprint: 26 × 22 world units (x = -13..+13, z = -11..+11).
- Canopy: 26 × 22 units; roof top y = 7.30; underside y = 7.05.
- Camera position: (8.5, 5.7, 7.8); target: (0.0, 1.35, -1.0); vertical FOV 54°.
- Camera is inside the building footprint and below the canopy underside. Elevated three-quarter interior view, not exterior or CCTV.
- Open camera-facing side and segmented side walls preserve a semi-outdoor workshop. Perimeter supports keep the vehicle corridor clear.
- Public circulation remains behind and along the left/rear side. No public road directly in front.

### Vehicle route and orientation
- Entry from rear/right circulation: (16.0, 0.12, -14.0).
- Entry opening approach: (12.0, 0.12, -5.5).
- Entry bend: (7.0, 0.12, -2.5).
- Service bay stop: (0.0, 0.12, 0.0).
- Forward exit bend: (-5.0, 0.12, -3.5).
- Left/rear exit opening approach: (-12.0, 0.12, -7.5).
- Exit to side/rear circulation: (-16.0, 0.12, -13.0).
- Placeholder vehicle local +Z is the explicit forward axis. Hood/headlights are at +Z; rear lamps at -Z. Heading uses atan2(direction.x, direction.z), with eased yaw before each movement segment.
- After servicing, the vehicle continues forward through a smooth leftward bend; no reverse, U-turn, or entrance reuse.

### Collision and route checks
- 14 static structural collision bodies: floor, canopy, wall segments, perimeter posts and beams.
- Route tests calculate crossing points at right/left wall planes and assert each route crosses only through its designated opening.
- Vehicle remains tween-driven: structural collision geometry and route-clearance validation are covered, not physics-driven vehicle collision simulation.
- Event contract, FIFO, deduplication, vehicle lifecycle, service beat, failure cleanup, session invalidation and idempotent cleanup remain unchanged.

### Validation — exact source commit
GitHub Actions run #51902873206: SUCCESS on source commit 405f45c78d364996512781f909e6d67b07d492aa.
Godot runtime: 4.3.stable.official.77dcf97d8.
- godot --headless --audio-driver Dummy --path . --editor --quit — parse/import exit 0.
- xvfb-run -a godot --audio-driver Dummy --path . --quit-after 10 — main-scene launch exit 0.
- godot --headless --audio-driver Dummy --path . --script res://tests/run_tests.gd — exit 0; event, FIFO, deduplication, lifecycle, route, wall-opening and camera-layout assertions passed.
- xvfb-run -a godot --audio-driver Dummy --path . --script res://tests/capture_garage_frame.gd — exit 0; interior-camera assertion passed; 14 collision bodies found; five route-stage screenshots saved.
- Android export: ANDROID_DEBUG_EXPORT_EXIT_CODE=0; APK identified as Android package; apksigner verified v1, v2 and v3 signatures.

### Build and visual evidence
- Android Debug APK artifact ID 17894432489: https://github.com/merlinsmth/bengkel-live/actions/runs/51902873206/artifacts/17894432489
- APK file: BengkelLive-CorePrototype-debug.apk; SHA-256 f6b95f9c23c97ab63456d9d7c1782246e23927fec31c17867919e0d6e067f19f; expires 2027-01-09 05:29 UTC.
- Screenshot artifact ID 17893633495: https://github.com/merlinsmth/bengkel-live/actions/runs/51902873206/artifacts/17893633495. Contains full interior with vehicle, approach, service, forward departure and separate side exit.
- Screenshots use Mesa llvmpipe desktop CI rendering. They validate scene capture, not Android GPU appearance or physical-device orientation.
- Physical vivo Y19s installation, orientation, safe-area/touch behavior and renderer comparison remain NOT DONE. Compatibility Renderer remains baseline; no final renderer selected.