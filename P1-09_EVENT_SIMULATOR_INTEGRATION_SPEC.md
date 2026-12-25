# BENGKEL LIVE — P1-09 EVENT SIMULATOR INTEGRATION SPECIFICATION

**Document ID:** P1-09  
**Status:** REVIEW DRAFT — NOT APPROVED  
**Work Package:** P1-09 — Event Simulator & Core Scene Integration  
**Scope:** Core Prototype only  
**Implementation status:** HOLD — no coding authorization  
**Governing decisions:** BL-035, BL-040, BL-042, BL-043, BL-044, BL-045  
**Related documents:** `TECHNICAL_DESIGN.md`, `EVENT_CONTRACT.md`, `AUTHORIZATION_CORE_PROTOTYPE.md`, `DECISION_LOG.md`, `P1-05A_FIFO_SPEC.md`, `P1-05B_DUPLICATE_PROTECTION_SPEC.md`, `P1-06_VEHICLE_STATE_MACHINE_SPEC.md`, `P1-07_LIFECYCLE_FAILURE_CLEANUP_SPEC.md`, `P1-08_CORRELATION_STALE_RESPONSE_SPEC.md`

---

## 1. Purpose

Define the observable integration contract between the local Event Simulator and the Core Prototype garage/vehicle lifecycle.

The integration must demonstrate that canonical local events can be validated, deduplicated, processed in deterministic FIFO order, and reflected in the garage scene without coupling the simulation to TikTok LIVE, production AI/TTS, or external services.

This document defines behavior and test expectations only. It does not authorize coding or prescribe a particular scene tree, class layout, signal architecture, storage mechanism, or implementation pattern.

## 2. Scope and authority

P1-09 covers:
- Local generation or selection of deterministic test events.
- Submission of events through the canonical event-ingestion path.
- Basic envelope and payload validation required by the Core Prototype.
- Duplicate protection and normal-event FIFO integration.
- Dispatch of supported events to the vehicle lifecycle and scene.
- Local deterministic AI/TTS stubs where needed to verify asynchronous response handling.
- Observable test scenarios and acceptance criteria.

The following remain excluded:
- TikTok LIVE connector or live account connection.
- Production AI/TTS, backend, paid API, or provider integration.
- Full gift processing and viewer-triggered mechanic activation.
- Production-grade moderation/sanitization or a production event validator.
- Production queue capacity, overflow, priority, retry, timeout, or scheduling policy.
- Final art assets or final renderer selection.

The approved Core Prototype scope and canonical documents take precedence over this specification. No PENDING item becomes an implementation requirement through this document.

## 3. Integration boundaries

The integration is divided into these logical responsibilities:

| Responsibility | Required observable behavior |
|---|---|
| Local Event Simulator | Produces/selects deterministic test envelopes using the approved local source. |
| Event Ingestion | Receives an event and applies the existing contract validation. |
| Duplicate Protection | Applies P1-05B using `event_id`; duplicates produce no repeated effect. |
| Normal Event FIFO | Applies P1-05A acceptance/arrival ordering for normal events. |
| Event Dispatch | Routes accepted supported events to the relevant Core Prototype behavior. |
| Vehicle Lifecycle | Owns vehicle instance creation, state transitions, session validity, and cleanup under P1-06/P1-07. |
| Scene Presentation | Reflects lifecycle-owned state through the temporary prototype scene. It does not independently decide event validity or lifecycle state. |
| Async Stub | Simulates AI/TTS request outcomes locally; it does not own vehicle state or cleanup. |

These are responsibility boundaries, not mandatory code modules or a prescribed software architecture.

## 4. Canonical event input

1. Every simulator event must use the canonical envelope in `EVENT_CONTRACT.md`.
2. The active local simulator source is `simulation`.
3. The simulator must not emit `tiktok_connector`; that source remains RESERVED/FUTURE and is not accepted in the Core Prototype.
4. Events must use registered event types and conform to the corresponding payload contract.
5. The event envelope `timestamp` records event creation time. It must not be used to reorder FIFO processing.
6. The simulator must be capable of producing repeatable test inputs. No random event ordering is required or implied.
7. Test fixtures may contain illustrative identifiers and timestamps, but must not establish production identifier formats, retention, or time policies.

The initial integration path needs only the event types necessary for the approved Core Prototype:
- `vehicle_arrival`
- the existing vehicle lifecycle/system events required by `EVENT_CONTRACT.md`
- `ai_dialogue_requested`, `ai_dialogue_ready`, `ai_dialogue_failed`
- `tts_requested`, `tts_ready`, `tts_failed`

This list does not authorize implementation of unrelated gift, chat, supporter, or mechanic-activation features.

## 5. Required processing behavior

For a normal event submitted by the simulator:

1. Receive the complete event envelope.
2. Validate the envelope and the supported event payload under `EVENT_CONTRACT.md`.
3. Reject malformed, unsupported, or disallowed-source events safely.
4. Apply duplicate protection under P1-05B using `event_id`.
5. If valid and not duplicate, accept the event into the normal FIFO path under P1-05A.
6. Process accepted normal events in acceptance/arrival order, not timestamp order.
7. Dispatch the event to its owning lifecycle or stub behavior.
8. Reflect only the resulting valid lifecycle state in the scene.

The list describes logical requirements, not a mandated code-level evaluation order. Existing P1-05A/P1-05B contracts govern exact FIFO and dedup semantics.

A rejected or duplicate event must not create another vehicle instance, repeat an effect, or partially mutate the scene.

## 6. Vehicle arrival and scene integration

For a valid, non-duplicate `vehicle_arrival` event:

- The game creates one vehicle instance associated with that accepted arrival.
- The created instance receives its own `vehicle_instance_id`.
- Its initial lifecycle state is `waiting`, as specified by P1-06.
- The scene presents the vehicle instance through the approved temporary Core Prototype geometry.
- Admission to the single service flow follows the existing FIFO and vehicle lifecycle contracts.
- The vehicle then follows only the canonical normal transition path:
  `waiting -> entering -> servicing -> leaving -> completed`.
- A vehicle must not skip or reverse canonical states because of a presentation callback or asynchronous AI/TTS result.
- A repeated arrival event with the same `event_id` must not create a second instance.

The initial functional scene may use primitive geometry under BL-044. This does not approve final character, vehicle, environment, animation, or art assets.

The approved visual service target remains approximately 3 seconds, with a maximum target of approximately 6 seconds, under BL-014. These are visual targets, not technical timeouts or permission to wait for AI/TTS.

## 7. FIFO, duplicate protection, and lifecycle path

- Normal events use the deterministic FIFO contract in P1-05A.
- Duplicate event handling uses P1-05B and `event_id`.
- Correlation checks for AI/TTS responses follow P1-08 and do not replace event deduplication.
- Failure cleanup, service-session invalidation, and resource release use the direct lifecycle path under BL-042/P1-07; they must not wait behind normal FIFO events.
- If an asynchronous response is waiting in FIFO when its session is invalidated, it must be revalidated at consumption and rejected when no longer eligible.
- Cleanup remains idempotent and scoped to the owning vehicle/session.
- The next eligible vehicle proceeds according to existing FIFO rules after the previous service flow is safely released.

No new queue, priority, capacity, overflow, retry, or scheduling policy is introduced. Any temporary capacity value is allowed only inside a controlled fixture explicitly labeled TEST-ONLY; it must not become runtime configuration.

## 8. Local AI/TTS stub integration

The Core Prototype may use deterministic local stubs to exercise request/response handling.

- Stub requests and responses must use the existing event types and correlation fields in `EVENT_CONTRACT.md`.
- AI dialogue and TTS remain separate request types.
- Stub responses must be associated with an existing request, matching vehicle instance, and active service session.
- P1-08 governs acceptance and rejection of stale, unknown, mismatched, expired, or invalidated responses.
- Stub output may provide test dialogue text or a simulated TTS-ready/failure outcome; it must not directly change vehicle state.
- Missing, failed, delayed, or rejected stub responses must not block vehicle movement or cleanup.
- No real network request, provider, backend, credential, paid service, streaming, or multi-response behavior is included.

Expiry equality, clock skew, multi-response semantics, and request-consumption details remain PENDING under P1-08 and must not be assumed by the simulator.

## 9. Scene and simulation independence

The garage scene must remain operable from local deterministic test events without:
- TikTok LIVE connectivity;
- an external backend;
- AI provider availability;
- TTS provider availability;
- production credentials.

The scene is a presentation of accepted game/lifecycle state. Visual animation completion must not silently override lifecycle state, bypass validation, or block direct cleanup.

This package does not define character personality, dialogue style, detailed mechanic behavior, or final animation choreography. Those belong in a separate character/behavior specification when that work package is scheduled. Project Owner ideas for character behavior should be captured there rather than added as unapproved scope to this integration contract.

## 10. Deterministic integration scenarios

| Test ID | Scenario | Expected result |
|---|---|---|
| ESI-01 | Simulator submits a valid `vehicle_arrival`. | One vehicle instance is created in `waiting`. |
| ESI-02 | Simulator submits the same arrival envelope/event again. | Duplicate protection prevents a second vehicle instance/effect. |
| ESI-03 | Simulator submits an incomplete or malformed envelope. | Event is rejected safely; scene and lifecycle remain unchanged. |
| ESI-04 | Simulator submits an unsupported event type. | Event is rejected safely; no unsupported feature is activated. |
| ESI-05 | Simulator submits `tiktok_connector` as source. | Source is rejected for Core Prototype. |
| ESI-06 | Two distinct valid normal events are accepted in sequence. | Processing follows acceptance/arrival FIFO order, regardless of timestamp values. |
| ESI-07 | A valid vehicle completes its normal lifecycle. | Scene reflects the canonical P1-06 state sequence through `completed`. |
| ESI-08 | A vehicle fails while active. | Direct P1-07 cleanup runs without waiting for normal FIFO. |
| ESI-09 | A second vehicle is waiting while the active vehicle fails. | Next eligible vehicle proceeds after safe service-flow release, under existing FIFO rules. |
| ESI-10 | Cleanup is invoked more than once. | No duplicate destructive release or terminal-state change occurs. |
| ESI-11 | An AI stub returns a matching valid response. | Response is eligible only under all P1-08 checks; it does not own vehicle state. |
| ESI-12 | A TTS stub returns a response against an AI request, or vice versa. | P1-08 rejects the request-type mismatch. |
| ESI-13 | A stub response is stale or its session was invalidated. | Response is rejected with no scene/lifecycle side effect. |
| ESI-14 | A response waits in FIFO while direct invalidation occurs. | Response is revalidated at consumption and rejected. |
| ESI-15 | AI/TTS stub is unavailable or returns failure. | Vehicle movement and cleanup continue. |
| ESI-16 | Simulator is used with no network/backend connection. | Core local simulation remains operable. |
| ESI-17 | Repeated deterministic test runs use the same accepted input sequence. | Observable event-processing and lifecycle outcomes are repeatable, excluding unspecified wall-clock timing. |
| ESI-18 | A scene animation callback arrives after lifecycle terminal state. | It cannot reactivate or mutate the terminal vehicle lifecycle. |

## 11. Acceptance criteria

P1-09 is ready for documentation approval when:

1. The simulator uses canonical envelopes and the approved `simulation` source.
2. Unsupported sources and event types are rejected safely.
3. Event validation, duplicate protection, and FIFO behavior remain consistent with EVENT_CONTRACT.md, P1-05A, and P1-05B.
4. A valid vehicle arrival creates only one vehicle instance.
5. Scene presentation follows the P1-06 lifecycle and does not own lifecycle decisions.
6. Direct cleanup and session invalidation remain independent of normal FIFO.
7. AI/TTS stubs follow P1-08 and cannot control vehicle state.
8. The prototype remains operable without TikTok LIVE, production backend, AI/TTS provider, or network dependency.
9. The integration scenarios ESI-01 through ESI-18 are reviewable and deterministic within the approved scope.
10. No new technical or production policy is introduced.

## 12. Explicitly PENDING / out of scope

The following remain PENDING or excluded:
- Waiting-state cancellation/withdrawal behavior under P1-06/P1-07.
- Exact `expires_at` equality behavior and clock-skew policy under P1-08.
- Multiple responses, streaming, and terminal-consumption semantics under P1-08.
- Technical timeouts, watchdogs, retries, replay, and fallback policy beyond existing approved behavior.
- Runtime queue capacity, overflow, priority, and production scheduling.
- Production event validation, moderation, username sanitizer, and rate limiting.
- Gift processing, viewer mechanic activation, slot-full policy, and character lifetime implementation.
- Character personality, detailed character behavior, and final animation choreography.
- TikTok LIVE connector, production AI/TTS/backend, providers, hosting, deployment, and paid services.
- Final renderer selection and numeric performance thresholds.

No PENDING item may be inferred as approved or implemented from this document.

## 13. Review and implementation gate

This document is submitted as **REVIEW DRAFT — NOT APPROVED** for independent read-only technical review.

- Review against the canonical event contract, approved architecture, authorization, and P1-05A through P1-08.
- Identify contradictions, missing integration cases, accidental scope expansion, or hidden technical assumptions.
- Do not modify approved decisions or resolve PENDING policies by assumption.
- No code or implementation is authorized.
- No production integration or paid service is authorized.
- Phase 1 remains **HOLD** until the Project Owner gives a separate, explicit instruction to start implementation.

**Status:** REVIEW DRAFT — NOT APPROVED.  
**Implementation:** HOLD — no coding authorization.
