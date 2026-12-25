# BENGKEL LIVE — P1-08 CORRELATION & STALE RESPONSE SPECIFICATION

**Document ID:** P1-08  
**Status:** APPROVED — DOCUMENTATION ONLY  
**Work Package:** P1-08 — Correlation & Stale Response Handling  
**Scope:** Core Prototype only  
**Implementation status:** HOLD — no coding authorization  
**Governing decisions:** BL-040, BL-042, BL-043, BL-044, BL-045  
**Related documents:** `TECHNICAL_DESIGN.md`, `EVENT_CONTRACT.md`, `P1-05A_FIFO_SPEC.md`, `P1-05B_DUPLICATE_PROTECTION_SPEC.md`, `P1-06_VEHICLE_STATE_MACHINE_SPEC.md`, `P1-07_LIFECYCLE_FAILURE_CLEANUP_SPEC.md`, `DECISION_LOG.md`, `AUTHORIZATION_CORE_PROTOTYPE.md`

---

## 1. Purpose

Define deterministic, testable rules for correlating asynchronous AI/TTS requests with their originating vehicle lifecycle and rejecting responses that are unknown, mismatched, expired, invalidated, or otherwise stale.

The goal is to prevent an asynchronous result for an earlier vehicle or service session from affecting a later vehicle, restoring a terminal lifecycle, recreating released resources, or delaying the garage simulation.

This document defines observable contract behavior only. It does not select a backend, AI/TTS provider, transport, persistence model, retry policy, timeout value, or implementation structure.

## 2. Scope and governing rules

This specification covers:
- Correlation of AI dialogue and TTS requests/responses.
- Matching response identity to the originating request and vehicle service session.
- Eligibility checks before a response can be consumed by the game.
- Rejection of stale or invalid responses.
- Interaction with event deduplication, FIFO, vehicle state, and direct lifecycle cleanup.
- Deterministic local test scenarios.

Authoritative constraints:
- BL-040: Core Prototype scope only; implementation remains HOLD until a separate explicit instruction.
- BL-042: normal events use deterministic FIFO; lifecycle invalidation and cleanup use a separate direct path and must be idempotent.
- P1-05A: normal event FIFO is based on acceptance/arrival order, not timestamps.
- P1-05B: `event_id` is the event identity used for duplicate protection; duplicate protection must not block direct lifecycle operations.
- P1-06: only the canonical vehicle states and transitions defined there are valid; `completed` and `failed` are terminal.
- P1-07: session invalidation and cleanup must not wait for AI/TTS completion or normal FIFO work.

If a conflict exists, approved decisions and canonical contracts take precedence.

## 3. Identifier responsibilities

The identifiers below are not interchangeable:

| Identifier | Responsibility |
|---|---|
| `event_id` | Identifies one event envelope; used by P1-05B for duplicate event protection. |
| `correlation_id` | Identifies the asynchronous request/response relationship. |
| `vehicle_instance_id` | Identifies the specific instantiated vehicle lifecycle. |
| `service_session_id` | Identifies the service session belonging to that vehicle lifecycle. |
| `expires_at` | Unix timestamp in milliseconds defining the validity boundary already required by EVENT_CONTRACT.md. |

Rules:
1. A response must carry the correlation fields required by its event contract.
2. A response must match the originating request's `correlation_id`.
3. A response must match the request's `vehicle_instance_id` and `service_session_id`.
4. The identifiers must match the currently valid lifecycle context, not merely a historical record.
5. `event_id` does not prove that a response belongs to a request; `correlation_id` does not replace event deduplication.
6. This specification introduces no new identifier, identifier format, global uniqueness guarantee, or persistence requirement.

## 4. Request context and lifecycle ownership

For local Core Prototype validation, every outstanding AI dialogue or TTS request must be traceable to its originating context using the existing contract fields:
- request type (`ai_dialogue` or `tts`);
- `correlation_id`;
- `vehicle_instance_id`;
- `service_session_id`;
- `expires_at`.

The game/lifecycle side remains authoritative for whether the vehicle and service session are eligible to receive a result. AI/TTS components return data or failure information; they do not own vehicle state, session validity, or cleanup.

A response must not create a vehicle, service session, or request context merely because its identifiers are syntactically present. It must be matched against an already established request and active lifecycle context.

No particular map, cache, database, object, or storage mechanism is prescribed.

## 5. Response acceptance requirements

An AI/TTS response may be consumed only when all applicable checks pass:

1. **Envelope validity:** the event passes the existing EVENT_CONTRACT.md envelope and payload validation requirements.
2. **Known request:** an outstanding request context exists for the response's `correlation_id`.
3. **Request type match:** the response type corresponds to the request type (AI dialogue response to AI dialogue request; TTS response to TTS request).
4. **Vehicle match:** `vehicle_instance_id` matches the originating request and current lifecycle.
5. **Session match:** `service_session_id` matches the originating request and remains active.
6. **Expiry validity:** the response has not passed the `expires_at` validity boundary defined by EVENT_CONTRACT.md.
7. **Lifecycle eligibility:** the vehicle lifecycle remains eligible to consume that result and has not reached a terminal state or been invalidated.
8. **Event duplicate protection:** the response event is not rejected as a duplicate under P1-05B.

If any required check fails, reject the response safely. Do not partially apply its payload.

The checks are logical acceptance requirements, not a mandated code-level evaluation order. Implementations must ensure invalidated sessions cannot accept late results, including when lifecycle invalidation occurs while a normal event is waiting in FIFO.

## 6. Expiry and time semantics

- `expires_at` is expressed as Unix timestamp milliseconds, as defined by EVENT_CONTRACT.md.
- It is a response-validity boundary; it is not a command to hold a vehicle in the service position.
- Vehicle movement and state transitions continue independently of AI/TTS completion.
- A response that has passed its validity boundary must be rejected even if its identifiers otherwise match.
- The event envelope `timestamp` is the event creation timestamp, not a substitute for current-time expiry validation or FIFO ordering.
- No new duration, timeout threshold, clock-skew allowance, grace period, or watchdog policy is introduced.

Exact boundary behavior at the instant where current time equals `expires_at`, and clock-source/clock-skew policy beyond the existing contract, remain PENDING unless already resolved in a canonical approved document. Do not invent a tolerance value.

## 7. Invalidation and stale-response behavior

A request becomes ineligible to affect the game when its associated service session is invalidated or its vehicle lifecycle is no longer eligible to receive the result.

This includes at minimum:
- Failure cleanup through the direct lifecycle path under BL-042/P1-07.
- Normal departure/completion when the lifecycle no longer accepts session-scoped asynchronous results.
- A response whose request context is no longer outstanding.
- A response associated with a different vehicle instance or service session.
- A response received after its validity boundary.

A stale or rejected response must not:
- change vehicle state;
- move a vehicle backward or forward in the state machine;
- reactivate `completed` or `failed`;
- restore an invalidated service session;
- recreate released resources;
- start or restart a vehicle/character animation;
- enqueue follow-up work that assumes the response was accepted;
- delay cleanup or admission of the next eligible vehicle.

The rejection path must be safe and must not crash the simulation. AI/TTS unavailability or rejection must not prevent the core garage simulation from continuing.

## 8. Interaction with FIFO, deduplication, and direct lifecycle

1. Normal event ordering remains governed by P1-05A. This specification does not add priority or reorder normal events.
2. Duplicate event handling remains governed by P1-05B using `event_id`.
3. Correlation matching is an additional semantic check; it is not a replacement for event validation or deduplication.
4. Lifecycle invalidation must take effect through the direct lifecycle path and must not wait behind normal FIFO work.
5. A response already waiting for normal event processing must still be rejected if its session has been invalidated before it is consumed.
6. A duplicate response event must not cause a second effect. A distinct event envelope that reuses an already-consumed correlation identifier must not be assumed valid solely because its `event_id` is new; it must still satisfy the outstanding-request and lifecycle checks.
7. No new queue, priority, capacity, overflow, or scheduling policy is introduced.

Whether a request may legitimately produce multiple independently consumable response events, and the exact one-response/terminal-consumption semantics for each request type, remain PENDING for explicit contract resolution. The Core Prototype tests must not silently assume streaming or multi-part response behavior.

## 9. AI dialogue and TTS separation

AI dialogue and TTS requests are separate asynchronous request types and must be correlated using their own existing request context.

- An AI dialogue response must not be accepted as a TTS response.
- A TTS response must not be accepted as an AI dialogue response.
- A failure response must match the corresponding request type and correlation context.
- A missing, failed, expired, or stale TTS result must not stop vehicle movement or lifecycle cleanup.
- A missing, failed, expired, or stale AI dialogue result must not stop vehicle movement or lifecycle cleanup.
- TTS cache/audio retrieval implementation remains outside this specification; an `audio_cache_key` does not itself establish that the response is eligible.

No AI/TTS provider, backend protocol, retry policy, fallback content, or production integration is selected here.

## 10. Failure and rejection outcomes

For this Core Prototype specification, the required observable outcome of a rejected response is:
- no game-state mutation from that response;
- no animation or resource side effect from that response;
- no lifecycle reactivation;
- continued normal simulation.

The specification does not mandate user-facing error text, logging format, telemetry, metrics, or a production alerting mechanism. Rejection observability beyond deterministic test assertions remains implementation detail/PENDING.

A valid AI/TTS failure event may be recognized as a failure result for its matching request, but the policy for retrying, regenerating, or replacing that result is not defined here.

## 11. Test cases

| Test ID | Scenario | Expected result |
|---|---|---|
| CSR-01 | A valid AI dialogue response matches an outstanding request and active vehicle session. | Response is eligible for consumption under the existing contract. |
| CSR-02 | A valid TTS response matches an outstanding TTS request and active vehicle session. | Response is eligible for consumption under the existing contract. |
| CSR-03 | Response contains an unknown `correlation_id`. | Response is rejected; no game-state effect occurs. |
| CSR-04 | Response has a mismatched `vehicle_instance_id`. | Response is rejected; no game-state effect occurs. |
| CSR-05 | Response has a mismatched `service_session_id`. | Response is rejected; no game-state effect occurs. |
| CSR-06 | AI response is presented against a TTS request, or vice versa. | Response is rejected as a request-type mismatch. |
| CSR-07 | Response arrives after its `expires_at` boundary. | Response is rejected as expired. |
| CSR-08 | Response arrives after direct lifecycle session invalidation. | Response is rejected; cleanup and service-flow release are unaffected. |
| CSR-09 | Response arrives after vehicle reaches `completed`. | Response is rejected; terminal state remains unchanged. |
| CSR-10 | Response arrives after vehicle reaches `failed`. | Response is rejected; terminal state remains unchanged. |
| CSR-11 | A response is waiting in normal FIFO when its session is invalidated through the direct path. | It is rejected when evaluated; it cannot affect the invalidated lifecycle. |
| CSR-12 | Same response event is delivered more than once. | P1-05B duplicate protection prevents repeated effects. |
| CSR-13 | A new event envelope reuses a correlation identifier with no outstanding eligible request. | Response is rejected; a new `event_id` does not make it valid. |
| CSR-14 | AI/TTS response is missing, failed, expired, or rejected. | Vehicle state machine and cleanup continue independently. |
| CSR-15 | A valid response for vehicle A arrives while vehicle B is the current service vehicle. | Response is rejected unless it matches the still-active originating context; it cannot affect vehicle B. |
| CSR-16 | Response has malformed/missing required correlation fields. | Event is safely rejected under EVENT_CONTRACT.md validation. |
| CSR-17 | A response arrives at the exact `expires_at` boundary. | Boundary interpretation remains PENDING; test must not assert an invented tolerance rule. |
| CSR-18 | One request produces multiple distinct response events using the same correlation identifier. | Consumption semantics remain PENDING; no multi-response behavior is inferred. |

## 12. Acceptance criteria

P1-08 is ready for documentation approval when:
1. Identifier responsibilities are distinct and consistent with EVENT_CONTRACT.md.
2. AI/TTS responses must match an existing request and its vehicle/session context.
3. Request type mismatch is rejected.
4. Expired, unknown, mismatched, invalidated, and terminal-lifecycle responses cannot affect game state.
5. A response waiting in FIFO is revalidated against current lifecycle validity when consumed.
6. Direct lifecycle invalidation is not blocked by normal FIFO or AI/TTS completion.
7. Event deduplication remains governed by P1-05B and is not confused with correlation matching.
8. AI/TTS failure or unavailability cannot block vehicle movement or cleanup.
9. No new event schema, identifier, timeout, retry, queue, capacity, overflow, provider, storage, or production policy is introduced.
10. CSR-01 through CSR-18 are reviewable, with explicitly PENDING cases preserved.

## 13. Explicitly PENDING / out of scope

The following remain PENDING or outside this specification:
- Exact equality behavior when current time equals `expires_at`, unless resolved by the canonical contract.
- Clock source, clock skew, and any tolerance/grace period.
- Whether each request type permits multiple response events or streaming/partial results.
- Exact request completion/consumption semantics and handling of competing success/failure responses.
- Retry, replay, regeneration, and fallback policy after AI/TTS failure.
- Technical timeout/watchdog values and cancellation API behavior.
- Persistence or recovery of outstanding requests across app/process restarts.
- Logging, telemetry, metrics, and production alerting details.
- Backend protocol, provider selection, TTS implementation, and production integration.
- Queue capacity, overflow, priority, and production scheduling.
- TikTok LIVE connector and deployment.

No PENDING item may be treated as an implementation requirement without separate review and required approval.

## 14. Review and implementation gate

This document has been reviewed by Gemini and received **ACCEPT**. It is approved by the Project Owner for documentation purposes only; this approval does not authorize implementation.

- READ-ONLY review is requested.
- Review against EVENT_CONTRACT.md, TECHNICAL_DESIGN.md, P1-05A, P1-05B, P1-06, P1-07, DECISION_LOG.md, and AUTHORIZATION_CORE_PROTOTYPE.md.
- No APPROVED decision is modified.
- No code or implementation is authorized.
- No production integration or paid service is authorized.
- Phase 1 remains **HOLD** until the Project Owner explicitly issues a separate instruction to start implementation.

**Gemini review:** ACCEPT — no mandatory corrections.  
**Status:** APPROVED — DOCUMENTATION ONLY.  
**Implementation:** HOLD — no coding authorization.
