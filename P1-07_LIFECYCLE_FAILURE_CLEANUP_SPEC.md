# BENGKEL LIVE — P1-07 LIFECYCLE & FAILURE CLEANUP SPECIFICATION

**Document ID:** P1-07  
**Status:** APPROVED — DOCUMENTATION ONLY  
**Work Package:** P1-07 — Lifecycle & Failure Cleanup  
**Scope:** Core Prototype only  
**Implementation status:** HOLD — no coding authorization  
**Governing decisions:** BL-040, BL-042, BL-043, BL-044, BL-045  
**Related documents:** `TECHNICAL_DESIGN.md`, `EVENT_CONTRACT.md`, `P1-05A_FIFO_SPEC.md`, `P1-05B_DUPLICATE_PROTECTION_SPEC.md`, `P1-06_VEHICLE_STATE_MACHINE_SPEC.md`, `DECISION_LOG.md`, `AUTHORIZATION_CORE_PROTOTYPE.md`

---

## 1. Purpose

Define the required behavior for vehicle lifecycle interruption, failure handling, session invalidation, and resource cleanup in the BENGKEL LIVE Core Prototype.

The goal is to ensure a failed or departing vehicle cannot leave the service flow blocked, retain an active asynchronous session, release the same resource twice, or allow stale AI/TTS output to affect a later vehicle.

This document specifies observable behavior and testable invariants. It does not prescribe code structure or authorize implementation.

## 2. Scope and governing rules

This specification covers:
- Failure handling for a vehicle in an active state.
- Direct lifecycle handling outside the normal FIFO event queue.
- Session invalidation/cancellation.
- Idempotent resource cleanup.
- Safe release of the service flow for the next eligible vehicle.
- Local deterministic tests for the Core Prototype.

The following rules remain authoritative:
- BL-040: Core Prototype scope only; implementation remains on HOLD pending a separate explicit instruction.
- BL-042: normal events use deterministic FIFO; failure cleanup, session invalidation, and resource release use a separate direct lifecycle path; cleanup is idempotent.
- BL-043: temporary queue-capacity values are TEST-ONLY fixtures; runtime/production capacity and overflow remain PENDING.
- P1-05A: direct lifecycle operations must not wait behind normal FIFO work.
- P1-05B: duplicate event protection must not suppress or block the direct lifecycle path.
- P1-06: active vehicle states and terminal-state behavior are defined by the Vehicle State Machine Specification.

If a conflict is found, the approved decision and canonical contract take precedence.

## 3. Lifecycle ownership and identifiers

1. Each vehicle lifecycle is associated with one `vehicle_instance_id`.
2. A service session is associated with that vehicle and identified by `service_session_id`.
3. Asynchronous requests/responses use the existing correlation fields: `correlation_id`, `vehicle_instance_id`, `service_session_id`, and `expires_at`.
4. Event identity (`event_id`) remains distinct from vehicle and service-session identity.
5. The lifecycle controller is authoritative for state transitions, session validity, and cleanup completion.
6. AI/TTS components may return content or failure results, but cannot own cleanup or hold the vehicle lifecycle open.

No new identifier, persistence model, storage mechanism, or global uniqueness guarantee is introduced here.

## 4. Direct lifecycle path

The following operations must use the direct lifecycle path and must not wait for a normal FIFO slot or for normal FIFO processing:
- Failure transition of an active vehicle to `failed`.
- Invalidation/cancellation of its active service session.
- Cancellation or invalidation of outstanding asynchronous work associated with that session, to the extent supported by the local prototype.
- Release of resources owned by the vehicle/session.
- Completion of cleanup and release of the service flow for the next eligible vehicle.

Direct lifecycle processing is not a second general-purpose event queue. It is a dedicated path for lifecycle safety operations required by BL-042.

Duplicate detection and FIFO ordering for normal events remain governed by P1-05A and P1-05B. A duplicate normal event must not prevent a valid direct cleanup operation from completing.

## 5. Required cleanup sequence

When a failure is detected in an active vehicle state, the observable cleanup sequence is:

1. **Establish terminal failure:** transition the active vehicle to `failed` according to P1-06.
2. **Invalidate service session:** mark the associated service session no longer active so later asynchronous responses fail validity checks.
3. **Stop or detach session work:** prevent outstanding AI/TTS or other session-scoped work from affecting the failed vehicle. The prototype may use deterministic local stubs; no production cancellation API is selected.
4. **Release owned resources safely:** release resources associated with the vehicle/session that were actually acquired.
5. **Finalize cleanup:** record/maintain that cleanup for this lifecycle has completed, without changing the terminal vehicle state.
6. **Release service flow:** allow the next eligible vehicle to proceed once the prior lifecycle no longer owns the service position or required shared resources.

The sequence describes required safety ordering, not a mandated code-level function breakdown. If a cleanup sub-operation fails, the implementation must not falsely claim that the affected resource was released; detailed recovery policy remains PENDING and must be separately reviewed before implementation.

## 6. Idempotency requirements

Cleanup must be safe when invoked more than once for the same vehicle lifecycle.

Required behavior:
- Repeated cleanup requests do not cause duplicate resource release.
- Repeated session invalidation leaves the session invalid.
- A terminal `failed` state remains `failed`.
- A terminal `completed` state must not be converted to `failed` by a late cleanup request.
- Cleanup after partial initialization safely handles resources that were never acquired.
- Cleanup after an already completed release does not repeat destructive release effects.
- Duplicate failure notifications do not create a second cleanup lifecycle or block the direct path.

Idempotency is defined by observable outcome. This document does not prescribe flags, locks, reference counting, object pools, or a particular resource manager.

## 7. Normal completion and departure

The normal completion path remains distinct from failure cleanup:

```text
waiting -> entering -> servicing -> leaving -> completed
```

On normal departure:
- The active service session must be invalidated when the lifecycle no longer accepts session-scoped asynchronous results, consistent with the event contract.
- Vehicle/session resources must be released safely.
- The vehicle remains `completed`.
- Late AI/TTS responses must be rejected.
- The next eligible vehicle may proceed after the service flow is released.

This specification does not redefine the precise event-emission timing already governed by `EVENT_CONTRACT.md`.

## 8. Failure sources and boundaries

The Core Prototype should validate cleanup behavior for at least:
- Vehicle asset/model loading failure.
- Failure during `entering`.
- Failure during `servicing`.
- Failure during `leaving`.
- AI/TTS request still outstanding when the vehicle fails or departs.
- Repeated failure/cleanup notifications.
- Resource already released or never successfully acquired.
- Next eligible vehicle waiting while the active vehicle is being cleaned up.

A vehicle in `waiting` is not covered by this active-state cleanup sequence. P1-06 marks waiting-state withdrawal/failure behavior PENDING. Do not infer or add a waiting-state cancellation transition here.

## 9. Asynchronous response rejection

After service-session invalidation, any asynchronous result associated with that session must be rejected if it no longer satisfies the existing `EVENT_CONTRACT.md` checks:
- matching outstanding `correlation_id`;
- matching existing `vehicle_instance_id`;
- matching active `service_session_id`;
- current time not beyond `expires_at`;
- lifecycle still eligible to receive the result.

A rejected stale result must not:
- change vehicle state;
- restore or reactivate a terminal vehicle;
- recreate released resources;
- restart service or departure animations;
- delay cleanup or admission of the next eligible vehicle.

P1-08 will specify correlation/stale-response behavior in greater detail. This document only records the cleanup-side requirements and does not replace P1-08.

## 10. Failure isolation and service-flow release

A vehicle failure must not permanently block the garage flow.

Required behavior:
1. The failure path is independent of normal FIFO processing.
2. AI/TTS completion is not a prerequisite for cleanup.
3. Cleanup is scoped to the failed vehicle/session and must not release resources owned by another active lifecycle.
4. The service position is released only when the prior vehicle no longer owns it and the required cleanup has completed.
5. The next eligible vehicle is selected according to the existing normal FIFO rules; no priority bypass is introduced.
6. A cleanup failure must be surfaced as a failure condition; the system must not silently pretend that all resources were released.

No queue capacity, overflow behavior, timeout threshold, retry count, or production recovery policy is selected.

## 11. Test cases

| Test ID | Scenario | Expected result |
|---|---|---|
| LFC-01 | Active vehicle fails while entering. | Vehicle becomes `failed`; direct cleanup begins without waiting for FIFO. |
| LFC-02 | Active vehicle fails while servicing. | Vehicle becomes `failed`; direct cleanup begins without waiting for FIFO. |
| LFC-03 | Active vehicle fails while leaving. | Vehicle becomes `failed`; direct cleanup begins without waiting for FIFO. |
| LFC-04 | Cleanup invalidates an active service session. | Session is no longer eligible to receive asynchronous results. |
| LFC-05 | AI/TTS response arrives after session invalidation. | Response is rejected and cannot affect vehicle or cleanup. |
| LFC-06 | Cleanup is invoked twice for the same failed vehicle. | No duplicate release or contradictory state occurs. |
| LFC-07 | Cleanup is invoked when a resource was never acquired. | Cleanup completes safely without attempting an invalid destructive release. |
| LFC-08 | Cleanup is invoked after resources were already released. | No second destructive release occurs. |
| LFC-09 | Failure cleanup occurs while normal FIFO contains distinct events. | Cleanup proceeds independently; normal FIFO ordering remains intact. |
| LFC-10 | Duplicate normal event is received during cleanup. | Duplicate is ignored under P1-05B; cleanup continues. |
| LFC-11 | Active vehicle fails while another eligible vehicle waits. | Failed vehicle is cleaned up; next vehicle can proceed after service flow release. |
| LFC-12 | A completed vehicle receives a late failure/cleanup notification. | Completed terminal state is preserved; no conversion to failed. |
| LFC-13 | Cleanup sub-operation reports failure. | Failure is surfaced; system does not falsely report that all resources were released. |
| LFC-14 | AI/TTS remains outstanding during vehicle failure. | Cleanup and service-flow release do not wait for AI/TTS completion. |
| LFC-15 | A waiting vehicle is withdrawn or fails before entering. | Behavior remains PENDING under P1-06; no new transition is inferred. |

## 12. Acceptance criteria

P1-07 is ready for documentation approval when:
1. Direct lifecycle operations are clearly separated from normal FIFO.
2. Failure from every active state follows P1-06 and reaches `failed`.
3. Session invalidation occurs before late asynchronous results can affect the lifecycle.
4. Cleanup is idempotent across repeated calls and partial initialization.
5. Cleanup does not alter terminal-state outcomes.
6. Cleanup does not wait for AI/TTS or normal FIFO processing.
7. Resource ownership is scoped so one vehicle's cleanup cannot release another lifecycle's resources.
8. The next eligible vehicle can proceed after the prior service flow is safely released.
9. Cleanup failure is not silently represented as successful resource release.
10. P1-05A, P1-05B, P1-06, BL-042, and EVENT_CONTRACT.md remain consistent.
11. No new timeout, retry, queue, capacity, overflow, storage, or production policy is introduced.
12. LFC-01 through LFC-15 are reviewable and testable within the approved Core Prototype scope.

## 13. Explicitly PENDING / out of scope

The following remain undecided or outside this specification:
- Waiting-state cancellation/withdrawal behavior.
- Exact technical timeout values and watchdog policy.
- Retry or recovery policy when a cleanup sub-operation fails.
- Persistent recovery across app/process restarts.
- Specific resource manager, object pooling, or memory reclamation strategy.
- Queue capacity, overflow, priority, and production scheduling.
- Production AI/TTS cancellation APIs or backend integration.
- TikTok LIVE connector and production deployment.
- New event types or event-schema changes.
- Final renderer and numeric performance thresholds.

These items must not be treated as implementation requirements until separately decided and documented.

## 14. Review and implementation gate

This document is approved for documentation and planning purposes following an independent Gemini technical audit with verdict **ACCEPT** and no mandatory corrections.

- The audit was READ-ONLY; no code was reviewed or authorized.
- No existing APPROVED decision is modified.
- Recovery/retry after cleanup sub-operation failure remains PENDING.
- Waiting-state cancellation/withdrawal remains PENDING.
- No production integration or paid service is authorized.
- Phase 1 remains **HOLD** until the Project Owner explicitly issues a separate instruction to start implementation.

**Status:** APPROVED — DOCUMENTATION ONLY.  
**Technical review:** GEMINI — ACCEPT; no mandatory corrections.  
**Implementation:** HOLD — no coding authorization.
