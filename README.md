# BENGKEL LIVE — First Playable Garage

Bounded Godot 4 / GDScript Core Prototype milestone implementing a local vehicle-arrival flow. This is temporary primitive geometry, not final art.

## Requirements

- Godot 4.3 or a compatible Godot 4 release.
- No network connection, TikTok LIVE account, backend, AI/TTS provider, credentials, or paid service is required.

## Run

1. Open this folder in Godot 4.
2. Open `project.godot` if the project manager asks for a project file.
3. Press **F5** to launch the configured garage main scene.
4. Click **Simulate vehicle arrival**. A placeholder vehicle enters from the rear/right-side access, stops in the service bay for a visual service beat, and exits via the separate left-side route toward the rear public road.
5. Use **Resubmit last event** to verify duplicate rejection. Use **Submit invalid event** to verify malformed-envelope rejection.

## Headless core tests

From this directory, run:

```sh
godot --headless --path . --script res://tests/run_tests.gd
```

The test script checks canonical envelope acceptance, invalid-event rejection without reserving the ID, duplicate submission rejection, rejection of `tiktok_connector`, and deterministic FIFO ordering independent of event timestamps.

## Scope and implementation notes

- Active event source: `simulation` only; event type: `vehicle_arrival` only.
- Normal events use deterministic FIFO. One vehicle occupies the service position at a time; queued arrivals are not rendered as a visible line of cars.
- Failure/session cleanup is a direct lifecycle method, independent of the normal event queue. Cleanup is idempotent and terminal states are not reactivated.
- Duplicate IDs are remembered in the running prototype process. This is an implementation-local deduplication set only; it establishes no TTL, eviction, storage-capacity, persistence, cross-session replay, or production guarantee.
- Queue capacity and overflow policy are not implemented. No runtime capacity limit is configured.
- Vehicle service presentation uses a simple local 3-second visual beat; it is not an AI/TTS timeout.
- Compatibility Renderer is configured as the approved initial baseline. No final renderer is selected.
- Android export/device validation has not been performed by this change. Do not infer vivo Y19s compatibility from desktop or headless testing.

## Current limitations

- Primitive geometry and placeholder UI only; no final assets, characters, animation choreography, or polished camera controls.
- The local simulator focuses on `vehicle_arrival`; unrelated gift, chat, supporter, and mechanic-activation event paths are excluded.
- Waiting-state cancellation is not implemented because P1-06 leaves it PENDING.
- Failure cleanup is implemented as a safe local lifecycle entry point, but no production recovery/retry policy is present.
- Physical Android validation, renderer comparison, and performance thresholds remain outstanding.
