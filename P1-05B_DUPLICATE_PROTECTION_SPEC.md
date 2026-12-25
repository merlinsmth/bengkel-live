# BENGKEL LIVE — P1-05B DUPLICATE PROTECTION SPECIFICATION

**Document ID:** P1-05B  
**Status:** APPROVED — DOCUMENTATION ONLY  
**Scope:** Core Prototype only  
**Implementation status:** HOLD — no coding authorization  
**Related decisions:** BL-040, BL-042, BL-043  
**Related documents:** `EVENT_CONTRACT.md`, `TECHNICAL_DESIGN.md`, `P1-05A_FIFO_SPEC.md`, `DECISION_LOG.md`

---

## 1. Purpose

This specification defines the expected duplicate-protection behavior for incoming events in the BENGKEL LIVE Core Prototype.

Its purpose is to prevent the same logical event from triggering more than one processing attempt or game effect while preserving the deterministic FIFO behavior defined in `P1-05A_FIFO_SPEC.md`.

This document specifies observable behavior and test expectations only. It does not authorize implementation.

## 2. Scope and boundaries

This specification applies to normal incoming events handled by the Core Prototype's event-processing path.

It does not define or authorize:

- Runtime or production deduplication capacity.
- A numeric TTL, retention duration, or record-expiration policy.
- A reset boundary or persistence guarantee across application sessions, process restarts, or devices.
- A specific storage mechanism, such as in-memory storage, LRU, ring buffer, or database.
- Retry, replay, or recovery policy after processing failure.
- Runtime queue capacity or queue-overflow behavior.
- Production connector behavior or production-scale guarantees.

Any such decisions remain **PENDING** and must be approved separately. Proposals or examples in other documents must not be treated as approved implementation requirements.

## 3. Event identity

1. `event_id` is the primary identity used to determine whether two incoming event envelopes represent the same event.
2. The comparison uses the canonical `event_id` value defined by the event contract.
3. If two otherwise valid envelopes carry the same `event_id`, they are treated as the same event for duplicate-protection purposes.
4. Differences in timestamp, event type, payload, or arrival time do not create a new identity when `event_id` is the same.
5. A different `event_id` represents a distinct event for this specification, subject to normal envelope validation.

The event contract remains authoritative for the required format and validity of `event_id`.

## 4. Required processing order

For the normal event-processing path, the expected logical order is:

1. Receive the event envelope.
2. Validate the envelope according to `EVENT_CONTRACT.md`.
3. Reject an invalid envelope. An invalid envelope must not reserve its `event_id` in a way that blocks a later valid envelope.
4. Check whether the valid event's `event_id` is already represented in the applicable deduplication state.
5. If it is a duplicate, ignore it for normal processing. It must not create another FIFO job or trigger another game effect.
6. If it is not a duplicate, allow it to proceed as a new normal event, subject to the FIFO rules in `P1-05A_FIFO_SPEC.md`.

This ordering is a behavioral contract for review and testing. It does not prescribe a storage implementation or retention duration.

## 5. Duplicate behavior

When a valid event arrives with an `event_id` already represented in the applicable deduplication state:

- The event is classified as a duplicate.
- It must not be accepted as additional normal FIFO work.
- It must not create a second vehicle or other duplicate game entity.
- It must not grant a second reward or repeat an event-driven game action.
- It must not alter the relative FIFO order of distinct events.
- It must not trigger an automatic retry or replay.

The duplicate decision applies only while the relevant deduplication record remains available under a future, separately approved retention/reset policy. This specification does not promise duplicate recognition after that record expires, is cleared, or is otherwise unavailable.

## 6. Relationship with FIFO

Duplicate detection is logically performed before a new normal event is admitted to the FIFO queue.

A duplicate must not be inserted as an additional FIFO job. Distinct valid events continue to follow the deterministic receipt-order FIFO behavior specified in `P1-05A_FIFO_SPEC.md`.

Example:

- Event A arrives and is accepted.
- A second envelope with the same `event_id` as A arrives and is classified as a duplicate.
- Event B arrives with a different `event_id` and is accepted.

Expected normal FIFO work: **A, then B**. The duplicate copy of A adds no work and does not change the order.

This section does not define queue capacity or overflow behavior.

## 7. Relationship with lifecycle and failure handling

Duplicate protection must not block or delay the direct lifecycle path required by BL-042.

In particular:

- Failure cleanup, session invalidation, and resource release remain on the direct lifecycle path defined by the approved architecture.
- Cleanup remains idempotent.
- Duplicate detection for normal incoming events must not prevent required lifecycle cleanup from executing.
- Duplicate protection does not replace lifecycle safeguards or authorize routing lifecycle cleanup through the normal FIFO queue.

## 8. Processing failure and unresolved boundaries

This specification does not define whether an event whose processing fails may later be retried, replayed, or reaccepted.

It also does not define how deduplication state behaves after:

- Application reset.
- Process termination or restart.
- A new application session.
- Deduplication-record expiration or eviction.
- Loss or clearing of the underlying deduplication state.

Until a separate decision is approved, no retry/replay guarantee and no cross-session or post-restart duplicate-protection guarantee may be inferred.

A failed event followed by a resend is therefore an explicitly unresolved policy case, not an implicit authorization to retry.

## 9. Test cases

The following cases define expected test observations. They do not establish runtime capacity, TTL, retention, or persistence requirements.

| Test ID | Scenario | Expected result |
|---|---|---|
| DUP-01 | A valid event arrives with an `event_id` not currently represented in deduplication state. | It is eligible for normal processing once. |
| DUP-02 | The same valid event is retransmitted while the first copy is still awaiting or undergoing normal processing, and its deduplication record is available. | The retransmission is classified as a duplicate and creates no second normal processing job. |
| DUP-03 | The same valid event is retransmitted after the first copy has been processed, while its deduplication record remains available. | The retransmission is ignored for normal processing and creates no second game effect. |
| DUP-04 | A retransmission uses the same `event_id` but a different timestamp. | It is classified as a duplicate. |
| DUP-05 | A retransmission uses the same `event_id` but a different payload or event-type value. | It is classified as a duplicate; it does not trigger another game effect. |
| DUP-06 | Event A arrives, then a duplicate of A, then distinct event B. | The duplicate adds no FIFO work; distinct events retain receipt-order processing: A, then B. |
| DUP-07 | An invalid envelope arrives with an `event_id` that is later used by a valid envelope. | The invalid envelope is rejected and does not reserve the ID in a way that blocks the later valid envelope. |
| DUP-08 | A duplicate arrives while another distinct normal event is being processed. | The duplicate creates no additional FIFO job and does not change the order of distinct events. |
| DUP-09 | A duplicate arrives while lifecycle cleanup or session invalidation is required. | Required direct lifecycle handling proceeds independently and cleanup remains idempotent, consistent with BL-042. |
| DUP-10 | Processing fails and the same event is subsequently resent. | No retry or replay behavior is implied by this specification. The result is governed by a separately approved failure/retry policy; absent such a decision, this case remains unresolved. |

## 10. Acceptance criteria

The specification is acceptable for documentation review when:

1. `event_id` is consistently identified as the primary duplicate-detection key.
2. Invalid envelopes are rejected before they can block a later valid event using the same ID.
3. A duplicate with an available deduplication record cannot create a second normal FIFO job or duplicate game effect.
4. Duplicate detection does not change the FIFO order of distinct valid events.
5. Direct lifecycle handling required by BL-042 remains independent of normal FIFO and duplicate filtering.
6. No capacity, TTL, retention duration, reset boundary, storage mechanism, retry policy, or production overflow policy is silently introduced.
7. DUP-01 through DUP-10 are reviewable and consistent with the referenced documents.
8. Unresolved behavior after failure, reset, expiration, or loss of deduplication state is clearly identified as pending.

## 11. Approval and implementation status

The Project Owner has approved this document as a **documentation specification only**, following an independent Gemini audit with verdict **ACCEPT**.

- This approval does not amend `EVENT_CONTRACT.md`, `TECHNICAL_DESIGN.md`, `P1-05A_FIFO_SPEC.md`, or `DECISION_LOG.md`.
- It does not create new runtime, retention, retry, storage, capacity, or production policies.
- It does not authorize coding, repository implementation, or production integration.
- Phase 1 remains **HOLD** until the Project Owner issues a separate explicit implementation authorization.

**Status:** APPROVED — DOCUMENTATION ONLY.  
**Implementation:** HOLD — no coding authorization.
