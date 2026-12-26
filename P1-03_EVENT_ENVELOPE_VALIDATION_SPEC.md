# BENGKEL LIVE — P1-03 EVENT ENVELOPE & BASIC VALIDATION SPECIFICATION

**Document ID:** P1-03  
**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT  
**Scope:** Core Prototype local event path only  
**Implementation:** AUTHORIZED under BL-046; local simulation only  
**Governing documents:** EVENT_CONTRACT.md, BL-035, BL-040, BL-042

## 1. Purpose

Define the minimum safe validation behavior for canonical local event envelopes before events can enter Core Prototype processing. EVENT_CONTRACT.md remains authoritative for field definitions, event types, sources, and payload contracts.

This is not a production-grade validator or a new event schema.

## 2. Canonical envelope

Every submitted event must use the canonical EVENT_CONTRACT.md envelope:
- schema_version
- event_id
- event_type
- timestamp
- source
- payload

All required envelope fields must be present and have the contract-defined types. Payload validation follows the selected event type's existing contract.

## 3. Source and scope rules

- Local simulator events use source simulation.
- game_system and ai_backend are permitted only for the existing internal/stub roles defined by EVENT_CONTRACT.md.
- tiktok_connector is RESERVED/FUTURE and must be rejected as an active Core Prototype source.
- Only event types needed by the approved Core Prototype path are processed.
- Gift activation, chat moderation, supporter features, live connector behavior, and other future features are not activated merely because event types exist in EVENT_CONTRACT.md.

## 4. Required validation behavior

The validation path must:
1. Reject incomplete envelopes.
2. Reject unsupported schema versions.
3. Reject empty or invalid event_id values according to the existing contract.
4. Reject unknown or unsupported event types for the active prototype path.
5. Reject disallowed sources.
6. Reject invalid timestamps or payload structures under existing contract requirements.
7. Reject malformed events safely without crashing.
8. Avoid trusting unknown extra fields or using them to mutate game state.
9. Prevent rejected events from partially mutating vehicle lifecycle or scene state.
10. Return an observable accepted/rejected outcome sufficient for deterministic local tests; exact logging/telemetry format is not prescribed.

This package does not prescribe code-level validation order or a particular implementation pattern.

## 5. Separation from other responsibilities

- P1-03 validates envelope and supported payload shape.
- P1-05B owns duplicate event protection using event_id.
- P1-05A owns deterministic FIFO for accepted normal events.
- P1-06 owns canonical vehicle state transitions.
- P1-07 owns direct lifecycle cleanup/invalidation.
- P1-08 owns asynchronous request/response correlation and stale-response eligibility.
- P1-09 owns integration of the simulator, event path, lifecycle, and scene.

Validation must not absorb or redefine these responsibilities.

## 6. Timestamp and queue rules

The envelope timestamp represents event creation time. It must not reorder normal FIFO processing; acceptance/arrival order is governed by P1-05A.

No new clock policy, expiry rule, timeout, retry, retention, capacity, overflow, priority, or production scheduling behavior is introduced here.

## 7. Verification scenarios

| Test ID | Scenario | Expected result |
|---|---|---|
| ENV-01 | Complete supported simulation vehicle_arrival envelope. | Accepted for subsequent processing, subject to other package rules. |
| ENV-02 | Missing required envelope field. | Safely rejected; no game-state mutation. |
| ENV-03 | Unsupported schema version. | Safely rejected. |
| ENV-04 | Empty/invalid event_id. | Safely rejected under existing contract. |
| ENV-05 | Unknown event_type. | Safely rejected for the active prototype path. |
| ENV-06 | Disallowed tiktok_connector source. | Rejected; no live connector path activated. |
| ENV-07 | Invalid timestamp or payload shape. | Safely rejected. |
| ENV-08 | Unknown extra field attempts to influence game behavior. | Extra field is not trusted or used for state mutation. |
| ENV-09 | Rejected event is submitted repeatedly. | Each attempt remains safely rejected; no partial effect. |
| ENV-10 | Two valid events have timestamps that conflict with arrival order. | Validation does not reorder them; P1-05A governs FIFO. |

## 8. PENDING / out of scope

Production-grade validation, field length/range limits not established in the canonical contract, moderation, username sanitizer, rate limiting, event retention, queue policy, connector authentication, and production security controls remain outside this specification or PENDING.

## 9. Review and implementation gate

Phase 1 Core Prototype implementation is authorized under BL-046. EVENT_CONTRACT.md and approved decisions take precedence. This authorization covers only the local prototype path; it does not authorize production validation, live connectors, or new operational policies.

**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT.  
**Implementation:** AUTHORIZED under BL-046, within the bounded Core Prototype scope.
