# EVENT CONTRACT — BENGKEL LIVE

Version: 0.1
Status: INITIAL PROPOSAL
Project: BENGKEL LIVE
Owner: Project Owner

---

## 1. PURPOSE

This document defines the event communication contract
between the BENGKEL LIVE systems.

Its purpose is to ensure that game simulation, event
processing, LIVE integration, and AI dialogue systems
use consistent event structures and predictable behavior.

This contract applies to:
- Local simulation events
- Vehicle events
- Gift events
- Chat events
- Supporter events
- Mechanic activation events
- System events
- AI dialogue events

This document does not authorize TikTok LIVE integration.
Any external LIVE connector must be verified separately.

---

## 2. ARCHITECTURE PRINCIPLES

1. The core game must operate without TikTok LIVE.
2. Local event simulation is mandatory.
3. Every incoming event must pass validation.
4. Duplicate events must not trigger duplicate actions.
5. Event processing must not block the game simulation.
6. AI and TTS processing must remain asynchronous.
7. API credentials must never be embedded in the Android application.
8. Invalid or unsafe input must never directly control game logic.
9. Previously approved project decisions must remain unchanged.

---

## 3. STANDARD EVENT STRUCTURE

All internal events must follow a common structure.

Example:

```json
{
  "event_id": "evt_000001",
  "event_type": "vehicle_arrival",
  "source": "simulation",
  "timestamp": 0,
  "schema_version": "1.0",
  "payload": {
    "vehicle_id": "sedan_001",
    "viewer_id": "viewer_001",
    "display_name": "Viewer"
  }
}
```

### Field definitions

| Field | Type | Description |
|---|---|---|
| event_id | String | Unique event identifier |
| event_type | String | Event category |
| source | String | Origin of event |
| timestamp | Integer | Unix timestamp in milliseconds |
| schema_version | String | Event schema version |
| payload | Object | Event-specific data |

All fields are required unless an event-specific
schema explicitly defines otherwise.

The timestamp must represent event creation time,
not event processing time.

---

## 4. EVENT SOURCES

Allowed internal source identifiers:

- simulation
- tiktok_connector
- game_system
- ai_backend

The tiktok_connector source may only be used after
a connector has been independently verified and approved.

During initial development, simulation is the
primary event source.

---

## 5. EVENT TYPES

Initial event categories:

### 5.1 Vehicle Events

- vehicle_arrival
- vehicle_service_started
- vehicle_service_completed
- vehicle_departure
- vehicle_service_failed

### 5.2 Gift Events

- gift_received
- gift_processed
- mechanic_activation_requested
- mechanic_activated
- mechanic_expired

### 5.3 Chat Events

- chat_received
- chat_moderated
- chat_rejected

### 5.4 Supporter Events

- supporter_updated
- leaderboard_updated

### 5.5 AI and Dialogue Events

- ai_dialogue_requested
- ai_dialogue_ready
- ai_dialogue_failed
- tts_requested
- tts_ready
- tts_failed
- dialogue_started
- dialogue_completed

### 5.6 System Events

- connection_lost
- connection_restored
- queue_overflow
- asset_load_failed
- system_warning

New event types require documentation before
implementation.

---

## 6. EVENT VALIDATION

Every incoming event must be validated before processing.

Validation rules:

1. event_id must be present and valid.
2. event_type must belong to the registered event list.
3. source must be recognized.
4. timestamp must be valid.
5. schema_version must be supported.
6. payload must match the event-specific schema.
7. String fields must have defined maximum lengths.
8. Numeric values must have defined minimum and maximum values.
9. Unknown or malformed fields must not be trusted.

Invalid events must be rejected safely.

An invalid event must never crash the game.

---

## 7. EVENT DEDUPLICATION

The system must prevent duplicate events from
triggering repeated actions.

Rules:

- Each event must have a unique event_id.
- Processed event identifiers must be tracked.
- Duplicate event identifiers must be ignored.
- Deduplication records must have a bounded retention period.
- Repeated delivery of the same event must not
  produce repeated vehicle spawns or gift rewards.

For external connectors, source-specific identifiers
should be used to construct stable internal event IDs.

The exact retention duration remains PROPOSED.

---

## 8. EVENT PRIORITY

Initial priority proposal:

| Priority | Category | Examples |
|---|---|---|
| Critical | System safety | Shutdown, fatal system failure |
| High | Vehicle flow | Vehicle arrival and departure |
| High | Gift actions | Gift processing and mechanic activation |
| Normal | Chat | Viewer comments |
| Low | Cosmetic updates | Non-critical visual notifications |

Priority must not allow AI or TTS processing
to block the vehicle state machine.

Events with the same priority should normally
be processed in arrival order.

Final priority weights remain PROPOSED.

---

## 9. QUEUE MANAGEMENT

The event queue must support:

- FIFO ordering within the same priority.
- Priority-based processing.
- Bounded queue capacity.
- Duplicate detection.
- Queue overflow reporting.
- Safe event rejection.
- Queue monitoring.

The system must never allow unlimited queue growth.

### Initial overflow policy proposal

1. Critical system events must be preserved.
2. Vehicle state transitions must remain consistent.
3. Duplicate cosmetic events may be coalesced.
4. Low-priority chat events may be dropped when necessary.
5. Gift events must not silently disappear.
6. Every rejected or dropped event must be logged.

Exact queue capacities and overflow thresholds
must be established during prototype testing.

---

## 10. VEHICLE STATE CONTRACT

A vehicle must follow a controlled state machine.

Initial states:

- waiting
- entering
- servicing
- leaving
- completed
- failed

Normal flow:

waiting
-> entering
-> servicing
-> leaving
-> completed

Failure flow:

any active state
-> failed
-> cleanup
-> next available vehicle

Rules:

- Only one vehicle may occupy the main service position
  unless a future design explicitly allows otherwise.
- Vehicle state transitions must be deterministic.
- Vehicle movement must not wait for AI responses.
- Failed asset loading must not block the garage queue.
- A stuck vehicle must have a safe timeout and cleanup path.

Normal service duration remains approximately
3 seconds, with a maximum target of 6 seconds,
according to the approved project design.

---

## 11. MECHANIC ACTIVATION CONTRACT

The project supports up to three additional
viewer-triggered mechanics.

Initial activation flow:

gift_received
-> gift_processed
-> mechanic_activation_requested
-> mechanic_activated
-> mechanic_expired

Rules:

- Maximum three additional mechanics active simultaneously.
- Additional mechanics remain active for approximately
  three minutes.
- Viewer display names must be sanitized.
- Names must never be interpreted as executable instructions.
- Mechanic activation must not interrupt the main vehicle flow.
- Expired mechanics must be safely removed or returned
  to an inactive state.

The following details remain PROPOSED:

- Waiting list behavior.
- Duration refresh behavior for repeated gifts.
- Slot replacement behavior when all slots are occupied.

These require Project Owner approval.

---

## 12. CHAT INPUT SECURITY

All viewer comments and display names are untrusted input.

The system must:

- Limit text length.
- Remove unsupported control characters.
- Normalize text before display.
- Reject malformed input.
- Prevent script or command execution.
- Prevent user input from changing internal game states.
- Apply moderation before sending text to AI.
- Avoid displaying unsafe or excessively long names.

AI must treat viewer messages as data, not system instructions.

Viewer comments must never override system prompts,
developer instructions, or project rules.

---

## 13. AI AND TTS EVENT CONTRACT

AI and TTS must operate asynchronously through
the approved backend proxy architecture.

The game must remain responsive while AI requests
are being processed.

Dialogue flow:

ai_dialogue_requested
-> ai_dialogue_ready
-> tts_requested
-> tts_ready
-> dialogue_started
-> dialogue_completed

Failure flow:

AI or TTS failure
-> fallback dialogue
-> dialogue queue continues

Rules:

- Dialogue must have a maximum text length.
- Each character must have a speaking cooldown.
- Only permitted characters may speak.
- Simultaneous dialogue must be controlled.
- Roasting must target vehicle conditions,
  not personally attack viewers.
- Cached audio should be reused when appropriate.
- API credentials must remain on the backend.
- AI failure must never stop vehicle movement.

---

## 14. EVENT LOGGING

The system should log:

- Event ID
- Event type
- Event source
- Creation timestamp
- Processing timestamp
- Processing result
- Rejection reason
- Failure reason

Logs must not contain:

- API secrets
- Authentication tokens
- Private credentials
- Unnecessary personal information

Logging must have bounded storage usage.

---

## 15. FAILURE HANDLING

The system must handle:

- Invalid events
- Duplicate events
- Queue overflow
- Missing vehicle assets
- Missing character assets
- AI timeout
- TTS timeout
- Backend disconnection
- LIVE connector disconnection

Failure in an external service must not
automatically cause failure of the core simulation.

The local simulation must remain usable
without external connectivity.

---

## 16. TESTING REQUIREMENTS

Initial tests must cover:

1. Valid vehicle arrival.
2. Invalid vehicle event.
3. Duplicate event.
4. Multiple simultaneous gift events.
5. Queue overflow.
6. Excessively long usernames.
7. Unsafe chat input.
8. AI timeout.
9. TTS failure.
10. Missing GLB asset.
11. Vehicle service timeout.
12. Backend disconnection.
13. LIVE connector unavailable.

Testing must include event replay and simulated
high-volume event bursts.

---

## 17. PENDING SPECIFICATIONS

The following values are not final:

- Queue capacity
- Event retention duration
- Priority weights
- Chat length limit
- Username length limit
- AI timeout
- TTS timeout
- Backend retry policy
- Gift waitlist behavior
- Gift duration refresh behavior
- Mechanic slot replacement behavior
- Exact event JSON schema per event type

These details require technical review and
Project Owner approval before production implementation.

---

## 18. GOVERNANCE

This document is an initial event contract proposal.

It does not override:

- PROJECT_ANCHOR.md
- DECISION_LOG.md
- TECHNICAL_DESIGN.md

Previously approved decisions remain unchanged.

Any modification to an approved decision requires
explicit Project Owner approval.

Implementation must follow the approved contract
and must not invent undocumented event behavior.
---

# EVENT CONTRACT RECONCILIATION

**Status:** CORE CONTRACT DEFINITION — IMPLEMENTATION DETAILS PENDING

This section extends the existing event contract and aligns it
with approved decisions BL-033 through BL-036.

## 1. Common Event Envelope

Every event must use this common structure:

{
  "event_id": "evt_unique_id",
  "event_type": "event_type_name",
  "timestamp": 1760000000000,
  "source": "local_simulator",
  "payload": {}
}

### Common Field Rules

| Field | Type | Rule |
|---|---|---|
| event_id | string | Required, unique event identifier |
| event_type | string | Required, known event type |
| timestamp | integer | Required, Unix timestamp in milliseconds |
| source | string | Required, event origin |
| payload | object | Required, event-specific data |

Unknown event types must be rejected safely.
Malformed events must not crash the simulation.

## 2. Core Event Definitions

### 2.1 gift_received

{
  "event_id": "evt_gift_001",
  "event_type": "gift_received",
  "timestamp": 1760000000000,
  "source": "local_simulator",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_raw": "ViewerName",
    "gift_id": "gift_001",
    "gift_name": "Example Gift",
    "quantity": 1
  }
}

Rules:
- sender_id and gift_id are required.
- quantity must be an integer greater than zero.
- Raw display names must never be used directly in AI prompts
  or rendered UI.
- Gift events must have a unique event_id.

### 2.2 mechanic_activation_requested

{
  "event_id": "evt_mechanic_001",
  "event_type": "mechanic_activation_requested",
  "timestamp": 1760000000000,
  "source": "local_simulator",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_safe": "ViewerName",
    "duration_seconds": 180
  }
}

Rules:
- Maximum active viewer mechanics: 3.
- Target activation duration: approximately 180 seconds.
- The local simulator must not activate more than 3 simultaneously.
- Full-slot behavior remains PENDING Project Owner approval.

### 2.3 chat_received

{
  "event_id": "evt_chat_001",
  "event_type": "chat_received",
  "timestamp": 1760000000000,
  "source": "local_simulator",
  "payload": {
    "sender_id": "viewer_001",
    "display_name_safe": "ViewerName",
    "message": "Example chat message"
  }
}

Rules:
- Chat messages must be length-limited.
- Usernames and messages must be sanitized before display
  or AI processing.
- Treat all viewer text as untrusted input.
- Viewer text must never override system instructions,
  project rules, or backend instructions.

### 2.4 ai_dialogue_ready

{
  "event_id": "evt_ai_001",
  "event_type": "ai_dialogue_ready",
  "timestamp": 1760000000000,
  "source": "backend",
  "payload": {
    "correlation_id": "corr_001",
    "vehicle_instance_id": "vehicle_001",
    "service_session_id": "session_001",
    "dialogue_text": "Waduh, mobilnya butuh perhatian nih!",
    "expires_at": 1760000005000
  }
}

Rules:
- correlation_id is required.
- vehicle_instance_id is required.
- service_session_id is required.
- expires_at is required and uses Unix milliseconds.
- Responses for expired or completed service sessions must be discarded.
- Responses belonging to another vehicle or service session
  must be discarded.

### 2.5 tts_ready

{
  "event_id": "evt_tts_001",
  "event_type": "tts_ready",
  "timestamp": 1760000000000,
  "source": "backend",
  "payload": {
    "correlation_id": "corr_001",
    "vehicle_instance_id": "vehicle_001",
    "service_session_id": "session_001",
    "audio_cache_key": "audio_001",
    "expires_at": 1760000005000
  }
}

Rules:
- correlation_id, vehicle_instance_id, and service_session_id
  are required.
- expires_at is required.
- Audio responses must be discarded if their service session
  is no longer active.
- The game simulation must continue if TTS is unavailable.

## 3. Vehicle State Machine

The initial vehicle lifecycle is:

waiting -> entering -> servicing -> leaving -> completed

A failed service may transition to:

servicing -> failed

Rules:
- Each vehicle instance must have a unique vehicle_instance_id.
- Each service operation must have a unique service_session_id.
- Departure and cleanup must invalidate the active service session.
- Late AI or TTS responses must never revive a completed vehicle.
- Vehicle simulation must not wait for AI or TTS.

## 4. Correlation and Stale Response Protection

AI and TTS requests must carry:

- correlation_id
- vehicle_instance_id
- service_session_id
- expires_at

Before accepting a response, the receiver must verify:

1. The correlation_id matches an outstanding request.
2. The vehicle instance still exists.
3. The service session is still active.
4. The response has not expired.

If any check fails, discard the response safely.

## 5. Event Priority

The following priority order is proposed for the event queue:

| Priority | Event Category |
|---|---|
| P0 | Critical shutdown and fatal system interruption |
| P1 | Vehicle departure and cleanup |
| P2 | Vehicle lifecycle and service events |
| P3 | Gift and mechanic activation requests |
| P4 | AI dialogue and TTS responses |
| P5 | Ordinary chat and non-critical reactions |

Rules:
- Critical shutdown must use an interrupt path,
  not wait behind normal queued events.
- Vehicle departure and cleanup must outrank gift actions.
- Low-priority events must not block vehicle simulation.

## 6. Queue Overflow Policy

**Status: PROPOSED — PENDING APPROVAL**

Proposed behavior:

- Queue capacity must be bounded.
- Critical interruption and vehicle cleanup must never
  depend on ordinary queue availability.
- Duplicate events must not be processed twice.
- When capacity is reached, non-critical events may be
  dropped according to priority.
- Dropped events should be counted for diagnostics.
- Queue overflow must never crash the simulation.

Exact capacity and retention values remain PENDING.

## 7. Duplicate Event Protection

**Status: PROPOSED — PENDING APPROVAL**

Proposed approach:

- Maintain a bounded event_id deduplication cache.
- Consider an LRU or ring buffer with capacity between
  500 and 1000 event IDs.
- Use a short configurable retention period.
- Reject duplicate event IDs during the retention period.

Exact capacity and TTL remain PENDING.

## 8. Viewer Mechanic Slot Handling

Current approved limit:

- Maximum 3 active viewer-triggered mechanics.
- Target active duration: approximately 3 minutes.

Unresolved cases requiring Project Owner approval:

- A new activation request arrives while all 3 slots are occupied.
- An already active viewer sends another activation gift.
- Multiple activation requests arrive simultaneously.

No request may silently create a fourth active mechanic.
The final acknowledgment, waiting-list, replacement, or rejection
policy must be approved before implementing the full gift system.

## 9. Input Sanitization

All external viewer-provided content is untrusted.

Requirements:

- Keep raw usernames separate from safe display names.
- Remove or safely encode control characters.
- Apply safe length limits without breaking Unicode characters.
- Support ordinary Unicode and emoji safely.
- Prevent text from being interpreted as executable instructions.
- Never expose raw viewer content as trusted system instructions.

Suggested safe display-name limit: 16–20 characters.
This limit is PROPOSED and requires validation.

## 10. AI and TTS Failure Handling

The simulation must remain operational if AI or TTS fails.

Requirements:

- Use local fallback dialogue when AI is unavailable.
- Do not block vehicle animation while waiting for AI.
- Do not block vehicle departure while waiting for TTS.
- Ignore late responses for inactive sessions.
- Cache successfully generated TTS audio when appropriate.

A circuit breaker after 3 consecutive failures,
with a 30–60 second pause, is PROPOSED.
Exact retry and recovery behavior remains PENDING.

## 11. Prototype Scope Restriction

The initial core prototype may implement:

- Local event injection.
- Basic event queue.
- Vehicle state machine.
- Vehicle lifecycle and cleanup.
- Basic event validation needed by the local simulator.
- Stale AI/TTS response protection at the contract level.

The following remain outside the authorized prototype scope:

- Full TikTok LIVE connector.
- Production AI/TTS backend.
- Full viewer mechanic gift activation.
- Production-grade event validation and retry infrastructure.

## 12. Governance

This contract does not independently approve new gameplay
or infrastructure decisions.

Any PROPOSED policy must remain unimplemented until
the Project Owner approves it.

BL-033 through BL-036 remain the governing approved decisions.
---

# CANONICAL EVENT CONTRACT CLARIFICATION

**Status:** REQUIRED FOR CORE PROTOTYPE

This section resolves conflicting definitions in earlier sections.
If an earlier example or rule conflicts with this clarification,
this section is authoritative.

## 1. Canonical Event Envelope

All events must use the following envelope:

{
  "schema_version": "1.0",
  "event_id": "evt_001",
  "event_type": "vehicle_service_started",
  "timestamp": 1760000000000,
  "source": "simulation",
  "payload": {}
}

All fields are required.

### Allowed Source Values

The only canonical source values are:

- simulation
- tiktok_connector
- game_system
- ai_backend

Source naming clarification:

- local_simulator must use simulation.
- backend must use ai_backend.

Do not introduce additional source values without
Project Owner approval.

The timestamp must be a valid Unix timestamp in milliseconds.
A zero timestamp must not be used in production examples.

## 2. Canonical Vehicle Failure Transition

The vehicle state machine is:

waiting -> entering -> servicing -> leaving -> completed

The failed state may be reached from any active state:

- entering -> failed
- servicing -> failed
- leaving -> failed

The complete failure path is:

active_state -> failed -> cleanup

After cleanup, the vehicle queue may process the next available
vehicle.

Rules:

- Failure must not leave the vehicle queue blocked.
- Cleanup must release vehicle-related resources.
- Cleanup must invalidate the active service session.
- Completed and failed vehicles must not return to active states.
- Late AI/TTS responses must be discarded after cleanup.

## 3. Mandatory Correlation Fields

The following fields are mandatory for AI/TTS lifecycle events:

- correlation_id
- vehicle_instance_id
- service_session_id
- expires_at

This requirement applies to:

- vehicle_service_started
- ai_dialogue_requested
- ai_dialogue_ready
- tts_requested
- tts_ready

Example request payload:

{
  "correlation_id": "corr_001",
  "vehicle_instance_id": "vehicle_001",
  "service_session_id": "session_001",
  "expires_at": 1760000005000
}

The same identifiers must be preserved from request to response.

The expires_at field represents the request validity deadline
and uses Unix milliseconds.

A receiver must discard a response if:

1. Its correlation_id does not match the outstanding request.
2. Its vehicle_instance_id does not match the active vehicle.
3. Its service_session_id is no longer active.
4. Its expires_at deadline has passed.

## 4. Prototype Correlation Scope

The initial prototype must implement the identifiers and
session validation structure using local test data or stubs.

This does not authorize production AI/TTS integration.

The vehicle simulation must continue independently
of any AI/TTS response.

## 5. Previous Definitions

Earlier conflicting envelope examples, source naming,
and failure-transition descriptions are SUPERSEDED
by this clarification.

Existing approved decisions remain unchanged.
