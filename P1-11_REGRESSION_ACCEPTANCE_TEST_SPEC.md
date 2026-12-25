# BENGKEL LIVE — P1-11 REGRESSION & ACCEPTANCE TEST SPECIFICATION

**Document ID:** P1-11  
**Status:** REVIEW DRAFT — NOT APPROVED  
**Scope:** Core Prototype only  
**Implementation:** HOLD — no coding authorization  
**Related:** EVENT_CONTRACT.md, AUTHORIZATION_CORE_PROTOTYPE.md, P1-05A through P1-10

## 1. Purpose

Consolidate cross-package regression coverage for the bounded Core Prototype: event contract, FIFO, duplicate protection, vehicle lifecycle, cleanup, correlation/stale responses, simulator integration, scene presentation, and Android validation.

This matrix does not create new product behavior, technical policy, or implementation authorization. Detailed expected behavior in each governing specification remains authoritative.

## 2. Test governance

- A test marked BLOCKED or NOT RUN is not a pass.
- Record failures against test ID, build/revision, and evidence.
- Do not weaken or remove tests to obtain a passing result.
- Report specification conflicts; do not resolve them by assumption.
- Any temporary queue-capacity value in a controlled fixture must be labeled TEST-ONLY under BL-043 and must never become runtime configuration or production policy.

## 3. Regression matrix

| Test ID | Scenario | Expected result | Traceability |
|---|---|---|---|
| REG-01 | Submit complete supported local vehicle_arrival envelope. | Passes applicable validation and enters approved path. | EVENT_CONTRACT, ESI-01 |
| REG-02 | Submit missing required envelope field or malformed payload. | Safely rejected; no lifecycle/scene mutation. | EVENT_CONTRACT, ESI-03 |
| REG-03 | Submit unsupported event type or tiktok_connector source. | Safely rejected; excluded integration is not activated. | EVENT_CONTRACT, ESI-04/05 |
| REG-04 | Deliver same accepted event identity repeatedly. | No second vehicle or repeated effect. | P1-05B, ESI-02 |
| REG-05 | Submit distinct normal events in known acceptance order with non-monotonic timestamps. | FIFO follows acceptance/arrival order, not timestamp. | P1-05A, ESI-06 |
| REG-06 | Process valid vehicle through normal lifecycle. | Only canonical transitions occur; completed remains terminal. | P1-06, ESI-07 |
| REG-07 | Fail active vehicle while normal FIFO work exists. | Direct cleanup/session invalidation is not delayed by FIFO. | P1-07, ESI-08 |
| REG-08 | Invoke cleanup repeatedly or after partial initialization. | Cleanup is idempotent; incomplete resource release is not reported as success. | P1-07, LFC-04/05/13 |
| REG-09 | Another eligible vehicle waits while active vehicle fails. | Next vehicle proceeds after safe service-flow release under existing FIFO rules. | P1-07, ESI-09 |
| REG-10 | Deliver duplicate event during/after cleanup. | Deduplication and lifecycle remain independent; cleanup continues. | P1-05B, P1-07 |
| REG-11 | Deliver valid AI response for outstanding matching request. | Eligible only under all P1-08 checks; response does not own lifecycle state. | P1-08, ESI-11 |
| REG-12 | Deliver AI/TTS response with mismatched type, vehicle, session, or unknown correlation. | Rejected without partial side effect. | P1-08, ESI-12/13 |
| REG-13 | Invalidate session while asynchronous response waits in FIFO. | Response is revalidated at consumption and rejected. | P1-08, ESI-14, CSR-11 |
| REG-14 | Deliver expired response or response after terminal state. | Rejected; terminal state/resources remain unchanged. | P1-08, CSR-07/09/10 |
| REG-15 | Make local AI/TTS stubs unavailable or return failure. | Vehicle movement and cleanup continue independently. | P1-08, ESI-15 |
| REG-16 | Run simulator without network, TikTok connector, backend, or provider. | Core local simulation remains operable. | BL-035, P1-09, ESI-16 |
| REG-17 | Repeat same deterministic input sequence. | Observable event/lifecycle outcomes are repeatable, excluding unspecified wall-clock timing. | P1-09, ESI-17 |
| REG-18 | Deliver late scene/animation callback after terminal lifecycle state. | Presentation callback cannot reactivate or mutate lifecycle state. | P1-09, ESI-18 |
| REG-19 | Run relevant accepted scenarios with Compatibility Renderer on vivo Y19s. | Results and environment evidence recorded; no numeric threshold inferred. | P1-10 |
| REG-20 | Run comparable scenarios with Mobile Renderer on vivo Y19s. | Results and environment evidence recorded; final renderer remains PENDING. | P1-10 |
| REG-21 | Compare paired renderer runs. | Differences, defects, workarounds, and limitations documented. | P1-10 |
| REG-22 | Verify prototype has no credential or production-service dependency. | Local prototype remains independent of secrets, paid services, and production integrations. | Authorization, BL-036 |

## 4. Unresolved cases and policy boundaries

The following are not pass/fail decisions until separately resolved:
- Exact expires_at equality and clock-skew tolerance.
- Multi-response, streaming, competing response, and terminal-consumption semantics.
- Waiting-state cancellation/withdrawal.
- Technical timeout/watchdog values and retry/recovery after cleanup sub-operation failure.
- Persistence or recovery across app/process restart.
- Runtime queue capacity, overflow, priority, and production scheduling.
- Numeric performance thresholds and final renderer selection.
- Production connector, moderation/sanitization, AI/TTS provider, backend, and deployment.

CSR-17 and CSR-18 remain unresolved boundary/semantics cases. Do not convert them into guessed assertions or claim them as passed implementation behavior.

## 5. Execution record

For each execution record test ID, date, tester/agent, repository commit, build ID, device/environment or NOT VERIFIED, renderer if applicable, fixture identity, expected/actual result, PASS/FAIL/BLOCKED/NOT RUN, evidence reference, and defect/follow-up reference.

Do not store credentials, tokens, passwords, or private viewer data in test records.

## 6. Acceptance gate

The Core Prototype may be recommended for Project Owner acceptance only when:
1. All applicable in-scope scenarios have been executed.
2. Each execution has traceable evidence and a result.
3. No unresolved critical/major defect is hidden or waived by this document.
4. Failed tests have a documented disposition through project governance.
5. PENDING cases remain excluded from pass/fail claims.
6. Android and renderer evidence is available or limitations are recorded.
7. The prototype works locally without TikTok LIVE, production backend, provider, credentials, or paid services.
8. No unapproved production policy, capacity, timeout, retry, or performance threshold has been introduced.
9. Implementation conforms to approved scope and exclusions.

Passing this matrix does not authorize production integration, release, or scope expansion.

## 7. Review and implementation gate

This is a review draft for the later full documentation audit. Review traceability and expected outcomes; do not resolve PENDING matters by assumption. No code or implementation is authorized. Phase 1 remains HOLD until a separate explicit Project Owner instruction.

**Status:** REVIEW DRAFT — NOT APPROVED.  
**Implementation:** HOLD — no coding authorization.
