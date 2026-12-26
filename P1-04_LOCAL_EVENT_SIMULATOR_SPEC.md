# BENGKEL LIVE — P1-04 LOCAL EVENT SIMULATOR SPECIFICATION

**Document ID:** P1-04  
**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT  
**Scope:** Core Prototype local simulation only  
**Implementation:** AUTHORIZED under BL-046; deterministic local fixtures only  
**Governing decisions:** BL-035, BL-040, BL-042, BL-043

## 1. Purpose

Define a deterministic local source of test events so the Core Prototype can be exercised without TikTok LIVE, network services, production backend, AI/TTS providers, or paid services.

P1-04 defines simulator behavior and test inputs. End-to-end simulator-to-scene integration is governed by P1-09.

## 2. Simulator requirements

The local simulator must:
1. Generate or select repeatable test envelopes using the canonical EVENT_CONTRACT.md structure.
2. Use source simulation for locally generated test events.
3. Support a controlled sequence of valid and invalid test inputs.
4. Allow the same fixture/sequence to be replayed for regression comparison.
5. Make the submitted sequence and expected scenario identifiable to the tester.
6. Exercise only event types within the approved Core Prototype scope.
7. Operate without network connectivity, TikTok LIVE, external backend, production AI/TTS, credentials, or paid services.
8. Keep test fixture data separate from production policy or runtime configuration.

The simulator does not need random generation. Deterministic fixtures are the baseline.

## 3. Initial in-scope event coverage

The initial simulator should support fixtures for:
- Valid vehicle_arrival.
- Malformed or incomplete event envelopes.
- Unsupported event type and disallowed source.
- Repeated event identity for duplicate-protection testing.
- Multiple distinct normal events for FIFO-order testing.
- Local AI dialogue and TTS request/response/failure stubs needed by P1-08.
- Lifecycle failure and cleanup scenarios using the existing canonical event contracts.

This list does not authorize full gift processing, chat moderation, supporter/leaderboard behavior, mechanic activation, or TikTok connector simulation.

## 4. Determinism and fixture boundaries

- A fixture sequence must be reproducible when the same fixture and relevant test setup are used.
- Event timestamp values must not be used to impose FIFO order.
- Fixture identifiers and timestamps are illustrative test data, not production identifier formats or clock policies.
- Any temporary queue-capacity value used to test a controlled fixture must be clearly labeled TEST-ONLY under BL-043.
- TEST-ONLY values must not be exposed as runtime settings, operational limits, or production overflow policy.
- The simulator must not infer or establish expiry equality, clock skew, timeout, retry, multi-response, or streaming behavior that remains PENDING.

## 5. Operator-visible behavior

For a test run, the simulator should make it possible to identify:
- Which fixture or event sequence is being submitted.
- Which event is currently being submitted.
- Whether the test input is intended to be valid, invalid, duplicate, or asynchronous stub data.
- The observable acceptance/rejection/result needed to evaluate the relevant test.

This does not prescribe a final UI, debug console, logging framework, or telemetry system.

## 6. Verification scenarios

| Test ID | Scenario | Expected result |
|---|---|---|
| SIM-01 | Run a valid vehicle-arrival fixture. | Same canonical envelope is submitted on repeat runs. |
| SIM-02 | Run a malformed-envelope fixture. | Invalid input is reproducibly submitted and safely rejected by validation. |
| SIM-03 | Run unsupported type/source fixtures. | Disallowed input is reproducibly rejected. |
| SIM-04 | Run repeated event_id fixture. | Duplicate-protection behavior can be observed without inventing dedup policy. |
| SIM-05 | Run multiple distinct normal events. | Known submission order is reproducible; P1-05A governs processing order. |
| SIM-06 | Run matching local AI/TTS stub response. | Response is evaluated under P1-08 correlation rules. |
| SIM-07 | Run stale/mismatched AI/TTS response fixture. | Response is rejected under P1-08 with no lifecycle side effect. |
| SIM-08 | Run local failure/cleanup scenario. | P1-07 direct lifecycle behavior can be exercised. |
| SIM-09 | Disable network access and run local fixtures. | Simulator remains operable without external services. |
| SIM-10 | Repeat a fixture sequence. | Event inputs and expected outcomes remain reproducible. |

## 7. Acceptance criteria

P1-04 is ready when:
1. Local test envelopes conform to EVENT_CONTRACT.md.
2. Source simulation is used for local simulator events.
3. Valid, invalid, duplicate, FIFO, lifecycle, and async-stub scenarios can be exercised.
4. Test sequences are deterministic and repeatable.
5. Simulator does not activate excluded future features.
6. No external service, credential, or paid API is required.
7. TEST-ONLY fixture values remain isolated from runtime/production policy.
8. No PENDING timing, retry, capacity, overflow, or response semantics are inferred.

## 8. PENDING / out of scope

Randomized/fuzz generation, production connector, live account data, gift-triggered mechanic activation, chat moderation, production validator, event persistence, replay after process restart, production queue capacity/overflow, timeout/retry/watchdog, streaming/multi-response semantics, and final simulator UI remain outside this specification or PENDING.

## 9. Review and implementation gate

Phase 1 Core Prototype implementation is authorized under BL-046. P1-09 defines the simulator-to-scene integration boundary. Keep the simulator deterministic and local; do not activate live connectors, production gift processing, or production policies.

**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT.  
**Implementation:** AUTHORIZED under BL-046, within the bounded Core Prototype scope.
