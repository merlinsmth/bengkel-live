# BENGKEL LIVE — P1-06 VEHICLE STATE MACHINE SPECIFICATION

**Document ID:** P1-06  
**Status:** APPROVED — DOCUMENTATION ONLY  
**Work Package:** P1-06 — Vehicle State Machine  
**Scope:** Core Prototype only  
**Implementation status:** HOLD — no coding authorization  
**Governing decisions:** BL-040, BL-042, BL-043, BL-044, BL-045  
**Related documents:** `PROJECT_ANCHOR.md`, `DECISION_LOG.md`, `AUTHORIZATION_CORE_PROTOTYPE.md`, `TECHNICAL_DESIGN.md`, `EVENT_CONTRACT.md`, `P1-05A_FIFO_SPEC.md`, `P1-05B_DUPLICATE_PROTECTION_SPEC.md`

---

## 1. Purpose

This specification defines the observable lifecycle and allowed state transitions of a vehicle instance in the BENGKEL LIVE Core Prototype.

The state machine must ensure that:
- A vehicle follows one deterministic normal lifecycle.
- Invalid or duplicate events cannot create conflicting vehicle instances or repeat effects.
- A failure from an active state reaches a terminal failure state and cleanup.
- Cleanup and session invalidation do not wait for the normal FIFO queue.
- Completed or failed vehicles cannot be reactivated by late asynchronous responses.
- The next eligible vehicle can proceed after the previous vehicle's lifecycle cleanup is complete.

This is a documentation specification for review. It does not authorize implementation.

## 2. Scope and authority

This specification applies only to the single-vehicle lifecycle required by the approved Core Prototype scope.

The existing architecture and decisions remain authoritative:
- BL-040 limits the Core Prototype scope and keeps Phase 1 implementation on HOLD until a separate explicit start instruction.
- BL-042 requires deterministic FIFO for normal events and a separate direct lifecycle path for failure cleanup, session invalidation, and resource release. Cleanup must be idempotent.
- BL-043 restricts temporary queue-capacity values to controlled TEST-ONLY fixtures. Runtime/production capacity and overflow policy remain PENDING.
- BL-044 permits temporary primitive geometry for initial scene/function validation only.
- BL-045 identifies vivo Y19s as the primary physical validation device; reported RAM/storage do not establish performance thresholds.

If this draft conflicts with an APPROVED decision or canonical contract, the approved decision/contract takes precedence and the conflict must be reported for correction.

## 3. Vehicle identity and lifecycle context

1. Each created vehicle must have a unique `vehicle_instance_id`.
2. An incoming `vehicle_arrival` event is identified and deduplicated by `event_id` under P1-05B before it can create a second vehicle instance.
3. `event_id` identifies an incoming event; it is not a substitute for `vehicle_instance_id`.
4. A service lifecycle that uses asynchronous AI/TTS correlation must carry the identifiers required by `EVENT_CONTRACT.md`: `correlation_id`, `vehicle_instance_id`, `service_session_id`, and `expires_at`.
5. A service session belongs to the specific vehicle instance and must be invalidated when that lifecycle ends or fails.
6. State changes are owned by the game/lifecycle logic. AI/TTS output is informational and must not directly advance, reverse, or restore vehicle state.

This document does not define identifier formats, persistence, global uniqueness across app restarts, or storage mechanisms beyond the existing event contract.

## 4. Canonical states

The canonical vehicle states already listed in `TECHNICAL_DESIGN.md` are retained:

| State | Meaning |
|---|---|
| `waiting` | A valid vehicle instance has been created and is waiting for admission to the service flow. |
| `entering` | The vehicle is moving from the entry side toward the service position. |
| `servicing` | The vehicle occupies the service position and the visual service sequence is active. |
| `leaving` | The vehicle is exiting the service position and moving out of the garage flow. |
| `completed` | The normal vehicle lifecycle has ended successfully. This is terminal. |
| `failed` | The vehicle lifecycle ended through a failure path. This is terminal. |

`completed` and `failed` are terminal states. Cleanup may release resources associated with either terminal outcome, but cleanup must not rewrite one terminal outcome into the other.

## 5. Allowed state transitions

### 5.1 Normal path

The only normal forward path is:

```text
waiting -> entering -> servicing -> leaving -> completed
```

Allowed transitions:

| From | To | Expected condition |
|---|---|---|
| `waiting` | `entering` | The vehicle is admitted to the service flow and the required service position is available. |
| `entering` | `servicing` | The vehicle reaches the service position and the service sequence begins. |
| `servicing` | `leaving` | The visual service sequence completes or is deliberately ended by the normal lifecycle controller. |
| `leaving` | `completed` | The vehicle has completed its exit from the active service flow. |

The normal visual service target remains approximately 3 seconds, with a maximum target of approximately 6 seconds, as recorded by BL-014 and the existing technical design. These are visual design targets, not newly defined technical timeout values.

### 5.2 Failure path

A failure may occur from any active state:

```text
entering  -> failed -> cleanup
servicing -> failed -> cleanup
leaving   -> failed -> cleanup
```

The failure transition must invoke the direct lifecycle path. It must not be queued behind normal FIFO work.

The existing documents identify `waiting` as a non-terminal state but do not explicitly define cancellation/removal behavior for a vehicle that fails or is withdrawn while waiting. That case is intentionally left **PENDING** in this draft and must not be silently assigned a new transition.

### 5.3 Forbidden transitions

The following transitions are not allowed:

- `completed` -> any other state.
- `failed` -> any other state.
- `entering` -> `waiting`.
- `servicing` -> `waiting` or `entering`.
- `leaving` -> `waiting`, `entering`, or `servicing`.
- Any transition caused solely by an AI/TTS response.
- Any transition that reactivates an instance after its service session has been invalidated.

A new arrival must create or refer to its own valid vehicle instance; it must not recycle a terminal instance by changing its state back to active.

## 6. Transition ownership and event relationship

The event envelope and event names remain governed by `EVENT_CONTRACT.md`. This state-machine document does not add event types or alter required payload fields.

Expected relationship to the existing event vocabulary:

- `vehicle_arrival`: validated and deduplicated before it can create a vehicle instance in `waiting`.
- `vehicle_service_started`: records the service-start/session context required by the event contract. It must not be interpreted as permission for AI/TTS to control the state machine.
- `vehicle_service_completed`: records completion of the visual service stage; the lifecycle controller then follows the normal departure path.
- `vehicle_departure`: records the departure lifecycle event.
- `vehicle_service_failed`: records a failure outcome and must be handled through the direct lifecycle path.

The precise event-emission timing and handler mapping must remain consistent with the canonical event examples and be confirmed during implementation planning. This draft does not authorize changing the event schema or adding new event types.

## 7. Single service position and vehicle sequencing

The existing technical design states that at most one vehicle occupies the main service position unless a future design is explicitly approved.

Accordingly, for this Core Prototype specification:
1. A vehicle may remain in `waiting` while another vehicle occupies the service position.
2. Only an eligible waiting vehicle may advance to `entering`.
3. A vehicle's failure cleanup or normal completion must release the service flow safely.
4. The next eligible vehicle may proceed after the previous vehicle's required lifecycle cleanup/release is complete.
5. This rule does not define queue capacity, overflow, priority, or scheduling policy.

The exact selection rule among multiple waiting vehicles is governed by the deterministic FIFO specification for normal events. This document does not add priority lanes or bypass rules.

## 8. Lifecycle cleanup and terminal-state invariants

Cleanup is a lifecycle operation, not a normal vehicle state and not a normal FIFO event.

Required invariants:
1. Failure cleanup, session invalidation/cancellation, and resource release use the direct lifecycle path required by BL-042.
2. Cleanup must be idempotent. Repeated cleanup calls must not double-release resources or produce contradictory state.
3. The active service session must be invalidated before late asynchronous responses can affect the vehicle.
4. A vehicle in `completed` or `failed` must never return to an active state.
5. Cleanup must not change `completed` into `failed`, or `failed` into `completed`.
6. A cleanup operation must not wait for normal FIFO processing.
7. The next eligible vehicle must not be blocked by stale AI/TTS work from the previous vehicle.
8. Resource cleanup must be safe if some resources were never created or were already released.

This document does not prescribe a specific resource-management API, object-pooling strategy, timeout value, or cleanup implementation.

## 9. Asynchronous AI/TTS isolation

AI/TTS is part of the slow/asynchronous path and must not block the vehicle's fast-path lifecycle.

For any AI/TTS response associated with a vehicle, acceptance requires all applicable checks already required by `EVENT_CONTRACT.md`:
- `correlation_id` matches the outstanding request.
- `vehicle_instance_id` matches the still-existing vehicle instance.
- `service_session_id` matches the currently active service session.
- Current time has not passed `expires_at`.
- The vehicle/session is still eligible to receive the response.

If the vehicle has completed, failed, departed, or its session has been invalidated, the response must be rejected as stale. It must not change vehicle state, recreate resources, restart animation, or block the next vehicle.

No AI/TTS provider, backend, retry policy, timeout threshold, or production integration is selected by this specification.

## 10. Failure cases in scope

The Core Prototype should be able to validate state-machine behavior for at least these failure categories, using local deterministic test conditions:

- Vehicle asset/model fails to load.
- Failure occurs while entering.
- Failure occurs while servicing.
- Failure occurs while leaving.
- Cleanup is requested more than once.
- An asynchronous AI/TTS response arrives after session invalidation.
- A terminal vehicle receives a late event/response that must not reactivate it.
- A distinct next vehicle is waiting while the previous vehicle fails and is cleaned up.

These are behavioral test categories, not a commitment to a particular error taxonomy or runtime recovery policy.

## 11. Test cases

| Test ID | Scenario | Expected result |
|---|---|---|
| VSM-01 | A valid, deduplicated vehicle arrival is accepted. | One vehicle instance is created in `waiting`. |
| VSM-02 | An arrival with the same already-processed `event_id` is received again while its dedup record is applicable. | No second vehicle instance is created. |
| VSM-03 | An eligible waiting vehicle is admitted to the service flow. | State changes from `waiting` to `entering`. |
| VSM-04 | A vehicle reaches the service position. | State changes from `entering` to `servicing`. |
| VSM-05 | The visual service sequence ends normally. | State changes from `servicing` to `leaving`. |
| VSM-06 | A vehicle exits the active service flow normally. | State changes from `leaving` to terminal `completed`. |
| VSM-07 | A failure occurs while the vehicle is `entering`. | State becomes `failed`; direct cleanup runs without waiting for FIFO. |
| VSM-08 | A failure occurs while the vehicle is `servicing`. | State becomes `failed`; direct cleanup runs without waiting for FIFO. |
| VSM-09 | A failure occurs while the vehicle is `leaving`. | State becomes `failed`; direct cleanup runs without waiting for FIFO. |
| VSM-10 | Cleanup is invoked repeatedly for the same failed vehicle. | Cleanup remains idempotent; no double release or contradictory state occurs. |
| VSM-11 | An AI/TTS response arrives after the service session is invalidated. | Response is rejected as stale and cannot change vehicle state. |
| VSM-12 | A completed or failed vehicle receives a late event/response. | Terminal state is preserved; the instance is not reactivated. |
| VSM-13 | The active vehicle fails while another eligible vehicle is waiting. | The first vehicle is cleaned up through the direct path; the next vehicle can proceed after release. |
| VSM-14 | An illegal backward transition is requested. | Transition is rejected; current state remains unchanged. |
| VSM-15 | An invalid vehicle-arrival envelope is received. | It is rejected before creating a vehicle instance. |
| VSM-16 | A waiting vehicle is withdrawn or fails before entering. | Behavior remains explicitly PENDING until a separate decision/specification resolves the waiting-state cancellation case. |

## 12. Acceptance criteria

P1-06 is ready for documentation approval when:
1. The canonical six states are consistent with `TECHNICAL_DESIGN.md`.
2. The normal path is limited to `waiting -> entering -> servicing -> leaving -> completed`.
3. Failure from every active state (`entering`, `servicing`, `leaving`) reaches `failed` and invokes direct cleanup.
4. `completed` and `failed` are terminal and cannot be reactivated.
5. Cleanup is idempotent and independent of normal FIFO.
6. The service-session/correlation requirements remain consistent with `EVENT_CONTRACT.md`.
7. AI/TTS cannot block or control vehicle state transitions.
8. The next eligible vehicle can proceed after the previous lifecycle releases the service flow.
9. No queue capacity, overflow, timeout, retry, priority, or production policy is introduced.
10. Unresolved waiting-state cancellation and precise event-handler timing remain explicitly identified rather than silently decided.
11. Test cases VSM-01 through VSM-16 are reviewable and consistent with the governing documents.

## 13. Explicitly unresolved / out of scope

The following remain PENDING or outside this specification:
- Behavior for cancellation/failure while in `waiting`.
- Exact event-handler and event-emission timing where the existing contract does not fully specify it.
- Technical timeout values for entering, servicing, or leaving.
- Queue capacity, overflow, priority, and production scheduling.
- Retry/replay behavior after failures.
- Persistent state recovery across app/process restarts.
- Multi-vehicle concurrent service positions.
- Production AI/TTS, TikTok LIVE connector, full gift processing, and deployment.
- Final renderer, performance thresholds, and production asset pipeline.

No PENDING item may be treated as an implementation requirement without the required separate decision.

## 14. Review and implementation gate

This document has passed independent Gemini audit (Verdict: ACCEPT) and is approved for documentation purposes under the Project Owner's standing delegation. This approval does not authorize implementation.

- It does not modify any APPROVED decision.
- It does not amend the event schema.
- It does not authorize coding or implementation.
- It does not authorize production integration or paid services.
- Phase 1 remains **HOLD** until the Project Owner issues a separate explicit instruction to start implementation.

**Status:** APPROVED — DOCUMENTATION ONLY.  
**Implementation:** HOLD — no coding authorization.
