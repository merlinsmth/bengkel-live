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

## Godot runtime validation

GitHub Actions workflow: `.github/workflows/godot-validation.yml`.

The workflow installs Godot 4.3.0 and records:
- Exact `godot --version` output.
- Project parse/import command and exit code.
- Configured main-scene headless launch command and exit code.
- Headless core/lifecycle test command and exit code.

Successful validation evidence for the exact pre-Android-build commit f17e3fd05f5675ea927c8f5c39c868b02773a549: [GitHub Actions run #51892728833](https://github.com/merlinsmth/bengkel-live/actions/runs/51892728833), conclusion SUCCESS. Godot runtime: 4.3.stable.official.77dcf97d8. The run validated project parse/import, main-scene launch, headless core/lifecycle tests, and route-frame capture. This evidence applies to commit f17e3fd05f5675ea927c8f5c39c868b02773a549; the Android export job added in this update is validated separately by its own run. Physical vivo Y19s testing remains NOT DONE.

## Route and geometry inspection — source-level only

The scene code defines:
- Rear/right entry lane centered at `x=5.1`, with entry point `(5.1, 0.12, -9.0)`.
- Service bay centered at `(0, 0.12, 0)`.
- Separate left exit lane centered at `x=-5.1`, with exit point `(-5.1, 0.12, -9.0)`.
- Rear public road centered at `z=-12.0`; there is no public-road mesh in front of the garage.

The rear-wall center segment is 3.0 units wide. The two side segments are each 2.0 units wide and positioned to meet the side walls, leaving 4.5-unit clear rear openings for the vehicle routes. Runtime inspection exposed that the camera look-at call originally ran before the camera entered the scene tree; it now runs after adding the camera. The camera was lowered to y=6.5 to prevent the canopy from hiding vehicles under the roof.

## Runtime validation evidence

GitHub Actions run [#51892647740](https://github.com/merlinsmth/bengkel-live/actions/runs/51891964474) completed successfully against the feature branch. The workflow also fails on engine script/runtime errors in its validation logs. Exact runtime: `4.3.stable.official.77dcf97d8`. Recorded commands and exit codes:

| Validation | Command | Exit code |
|---|---|---:|
| Project parse/import | `godot --headless --audio-driver Dummy --path . --editor --quit` | 0 |
| Main scene launch with software display | `xvfb-run -a godot --audio-driver Dummy --path . --quit-after 10` | 0 |
| Core and lifecycle tests | `godot --headless --audio-driver Dummy --path . --script res://tests/run_tests.gd` | 0 |
| Route frame capture | `xvfb-run -a godot --audio-driver Dummy --path . --script res://tests/capture_garage_frame.gd` | 0 |

All lifecycle and core test assertions printed PASS. The CI artifact `garage-route-inspection` contains entry, service-bay, and exit frames. Visual inspection confirms the rear/right route reaches the service bay, the separate left/rear route leads toward the road behind the building, and no public road is placed directly in front. The camera now shows the service vehicle without the canopy covering it. The vehicle is visible through the widened 4.5-unit rear openings; at the mid-exit frame its lower silhouette is partly screened by the rear wall from this camera angle, but the path itself remains open. This is a remaining visual-clarity limitation, not a claimed collision test.

Android export/device validation on the physical vivo Y19s remains NOT DONE until an APK is installed and exercised on that device. Compatibility-vs-Mobile renderer comparison also remains NOT DONE and no final renderer is selected.
