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

## Lifecycle test coverage

`tests/run_tests.gd` covers:
- Normal state progression through entering, servicing, leaving, and completed.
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

The workflow has been added to the PR branch. Until a GitHub Actions run completes successfully, no Godot runtime result is claimed as passed. Physical vivo Y19s testing remains unperformed.

## Route and geometry inspection — source-level only

The scene code defines:
- Rear/right entry lane centered at `x=5.1`, with entry point `(5.1, 0.12, -9.0)`.
- Service bay centered at `(0, 0.12, 0)`.
- Separate left exit lane centered at `x=-5.1`, with exit point `(-5.1, 0.12, -9.0)`.
- Rear public road centered at `z=-12.0`; there is no public-road mesh in front of the garage.

The rear-wall center segment was narrowed to preserve a clear route opening around the vehicle as it crosses the wall line. This is a coordinate/geometry review, not a visual inspection. No rendered screenshot has yet been reviewed; camera occlusion, perceived route clarity, and final visual confirmation remain open until a Godot frame is captured and inspected.

## Current validation status

The workflow is the available Godot 4 validation path. The prior authoring environment did not have a Godot executable and could not access the network to install one. No CI run result is asserted in this document until GitHub Actions reports it. Android/device validation and renderer comparison are not claimed.
