# BENGKEL LIVE — CHARACTER BEHAVIOR & INTERACTION DESIGN

**Document ID:** BL-CHAR-001  
**Status:** WORKING DRAFT — NOT APPROVED  
**Scope:** Character behavior, dialogue, reactions, gestures, and interaction choreography for BENGKEL LIVE  
**Implementation status:** NOT AUTHORIZED — Phase 1 remains HOLD

## 1. Purpose

This document will define how BENGKEL LIVE characters behave and interact so that the workshop feels lively, entertaining, readable, and consistent during a LIVE session.

It complements the approved visual direction and technical work-package specifications. It does not authorize implementation or change any approved technical decision.

## 2. Design Principles

1. Characters should be recognizable through distinct behavior, not only appearance.
2. Dialogue and reactions should support the live-show rhythm without everyone speaking at once.
3. Humor and roasting should target vehicle condition or fictional situations, not demean viewers.
4. Character actions must remain readable on a mobile screen.
5. Behavior must not take ownership of event validation, FIFO, deduplication, vehicle lifecycle, or cleanup responsibilities.
6. Any behavior dependent on production AI, TTS, TikTok LIVE, or runtime policies remains proposed until separately approved.

## 3. Established Character and Show Context

The current project concept establishes:

- RONNN is the main host, positioned at the host desk in the left foreground, interacting with viewers and reading comments.
- Three workshop mechanics work around the vehicle in the central service area.
- Characters use a semi-chibi 3D visual direction.
- The workshop is bright, colorful, and designed as an entertaining roadside garage.
- Dialogue is in Indonesian.
- Characters should not all speak simultaneously; dialogue queue and cooldown are part of the planned interaction approach.
- Roasting focuses on vehicle condition rather than insulting the viewer.
- A gift may temporarily turn its sender into an AI-controlled mechanic character named after the sender's username, for approximately three minutes; the concept currently states a maximum of three additional viewer mechanics active simultaneously. These are concept-level constraints and must be reconciled with approved technical/runtime policies before implementation.

These points are recorded as existing project context, not as a complete behavior specification.

## 4. Character Behavior Profiles — To Be Defined

### 4.1 RONNN — Main Host

Established role:
- Main host and viewer-facing presenter.
- Reads comments and guides the audience through the workshop show.

Open design fields:
- Core personality and temperament: **TBD**
- Speaking rhythm and vocabulary: **TBD**
- Signature phrases / catchphrases: **TBD**
- Humor and roasting intensity: **TBD**
- Reactions to ordinary, unusual, expensive, damaged, or impressive vehicles: **TBD**
- Gestures, facial expressions, and idle behavior: **TBD**
- How RONNN hands conversation to mechanics: **TBD**
- How RONNN handles quiet periods, busy periods, and conflicting audience input: **TBD**

### 4.2 Mechanic A — Profile TBD

- Personality contrast: **TBD**
- Mechanical specialty or show role: **TBD**
- Dialogue style and catchphrases: **TBD**
- Roasting style and boundaries: **TBD**
- Signature gestures and reactions: **TBD**
- Relationship with RONNN and other mechanics: **TBD**

### 4.3 Mechanic B — Profile TBD

- Personality contrast: **TBD**
- Mechanical specialty or show role: **TBD**
- Dialogue style and catchphrases: **TBD**
- Roasting style and boundaries: **TBD**
- Signature gestures and reactions: **TBD**
- Relationship with RONNN and other mechanics: **TBD**

### 4.4 Mechanic C — Profile TBD

- Personality contrast: **TBD**
- Mechanical specialty or show role: **TBD**
- Dialogue style and catchphrases: **TBD**
- Roasting style and boundaries: **TBD**
- Signature gestures and reactions: **TBD**
- Relationship with RONNN and other mechanics: **TBD**

### 4.5 Viewer-Summoned Temporary Mechanic

Concept already established:
- Character is associated with the sender's username.
- AI-controlled while active.
- Concept duration is approximately three minutes.
- Concept maximum is three additional active viewer mechanics.

Open design fields:
- How the temporary mechanic is introduced: **TBD**
- How it is welcomed by RONNN and the regular mechanics: **TBD**
- Allowed dialogue and behavior boundaries: **TBD**
- How its active period is communicated: **TBD**
- Farewell and removal choreography: **TBD**
- Behavior when all conceptual slots are occupied: **TBD — production policy remains pending**

## 5. Interaction and Show Beats

The following are planning categories, not finalized scripts:

1. Vehicle arrival and first impression.
2. Host greeting and vehicle introduction.
3. Mechanics inspect the vehicle.
4. Diagnosis, disagreement, or humorous discovery.
5. Repair activity and visual reactions.
6. Repair completion and reveal.
7. Viewer comment or gift reaction.
8. Temporary mechanic arrival, participation, and departure.
9. Quiet-period behavior when no new vehicle or event arrives.
10. Recovery behavior when a dialogue or animation cannot be delivered.

For each beat, define: trigger, speaking character, optional supporting characters, dialogue intent, gesture/animation, duration target (if later approved), interruption rule, and fallback behavior.

## 6. Dialogue, Turn-Taking, and Safety

- Indonesian is the established dialogue language.
- Avoid simultaneous dialogue that makes the show difficult to follow.
- Preserve the planned dialogue queue/cooldown concept; exact runtime values remain unspecified.
- Roasting targets the vehicle, its condition, or fictional workshop situations—not the viewer's identity, personal traits, or username.
- Viewer-provided text and usernames must be treated as untrusted input and filtered according to a separately approved policy.
- Do not invent factual claims about a real viewer.
- Define fallback/short reactions for unavailable AI/TTS without blocking the vehicle simulation; exact implementation belongs to the relevant technical design and remains outside this behavior draft.

## 7. Animation and Expression Library — To Be Defined

For each character, plan reusable categories:
- Idle / listening.
- Speaking.
- Thinking / inspecting.
- Surprise.
- Confusion.
- Amusement / laughter.
- Disagreement.
- Approval / success.
- Disappointment.
- Work actions around the vehicle.
- Greeting / farewell.

Specific animation names, rigs, assets, timing, and technical implementation are **TBD**.

## 8. Character Consistency and Review Criteria

A future review should verify:
- Each regular character is distinguishable without name labels.
- Dialogue voice and reactions remain consistent with the approved profile.
- Character banter does not overwhelm the host or obscure the vehicle action.
- Viewer-facing humor remains playful and vehicle-focused.
- Temporary viewer mechanics fit the established cast without breaking scene readability.
- Character behavior does not bypass technical event/lifecycle ownership or pending production policies.

## 9. Open Decisions

No new character personality, catchphrase, mechanic specialty, dialogue duration, AI/TTS provider, production capacity, or slot-full policy is approved by this draft.

Record future decisions in the appropriate project decision process. Do not silently convert proposals in this document into approved requirements.

## 10. Implementation Gate

**Phase 1 implementation remains HOLD.**

This document is planning-only. It does not authorize coding, asset production, animation implementation, AI/TTS integration, TikTok LIVE integration, or paid services.

The document must be reviewed and explicitly approved through the project's governance process before any implementation work based on it begins.

## 11. Owner Input Needed

The Project Owner is invited to contribute ideas for:
- RONNN's personality and hosting style.
- The three mechanics' contrasting personalities.
- Catchphrases, roasting styles, and comedic boundaries.
- Signature gestures, facial expressions, and recurring jokes.
- How mechanics react to different vehicle types and conditions.
- How viewer-summoned mechanics join, interact, and leave.

These inputs should be captured before the profiles and interaction beats are finalized.
