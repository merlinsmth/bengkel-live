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

## Explicit boundaries

- Waiting-state cancellation is not implemented because P1-06 leaves it PENDING.
- No queue capacity, overflow policy, priority, TTL, dedup eviction, retry, timeout, persistence, or cross-session replay policy is introduced.
- Duplicate IDs are tracked only for the lifetime of the running prototype process. No cross-session guarantee is claimed.
- The local simulator accepts only `vehicle_arrival` from `simulation` for this milestone.
- No TikTok LIVE, gifts, chat moderation, supporter features, production AI/TTS, backend, paid service, or deployment code is present.
- Android export/device testing and renderer comparison remain unperformed until an actual Godot toolchain and physical device run are available.

## Test status

A headless test script is included at `tests/run_tests.gd`. It is intended to run with:

```sh
godot --headless --path . --script res://tests/run_tests.gd
```

The authoring environment used for this change did not have the Godot executable available, and network access was unavailable to install it. Therefore no Godot parse, scene-launch, or headless runtime test is claimed as passed. The test script and project must be run in Godot 4 before the milestone can be marked complete.
