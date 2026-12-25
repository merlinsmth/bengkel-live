# BENGKEL LIVE — P1-02 GARAGE SCENE FOUNDATION SPECIFICATION

**Document ID:** P1-02  
**Status:** REVIEW DRAFT — NOT APPROVED  
**Scope:** Core Prototype presentation only  
**Implementation:** HOLD — no coding authorization  
**Governing decisions:** BL-040, BL-044, BL-045

## 1. Purpose

Define the minimum observable garage scene required to validate the Core Prototype vehicle flow. The scene is a functional presentation baseline, not final art direction or a complete character behavior/animation specification.

## 2. Approved visual reference

Preserve the approved composition:
- Bright, colorful roadside garage.
- RONNN at the host desk in the left foreground, with screen/chat presentation.
- One vehicle clearly visible in the central service area, primarily from the side.
- Up to three temporary donor-backed mechanic positions around the vehicle; positions are occupied only when eligible donor-backed characters are active and may remain empty. Do not imply permanent background mechanic NPCs.
- LIVE-style comment, supporter, and event panels may be represented as local visual placeholders only.
- Vehicle entry is from the right side of the screen.
- Character style is semi-chibi 3D.

## 3. Functional scene requirements

1. The garage scene can be launched locally without network or production services.
2. The vehicle presentation area is visually distinguishable from the host area and UI panels.
3. The vehicle silhouette and driver silhouette remain readable at the intended camera view.
4. The scene can present the lifecycle states driven by the vehicle lifecycle owner.
5. Presentation callbacks do not independently create, validate, complete, fail, or reactivate a vehicle lifecycle.
6. Temporary primitive geometry is permitted for functional validation under BL-044.
7. Temporary geometry and placeholder UI must be clearly treated as prototype assets, not final art.
8. Placeholder LIVE UI should reserve clear visual regions for vehicle owner identity, activity/supporter information, and participation guidance without requiring final panel styling or production platform integration.
8. The scene must not require final character models, final animation choreography, or final environment assets to validate event/lifecycle behavior.

## 4. Scene and lifecycle boundary

The scene presents state owned by the vehicle lifecycle specification. It must not:
- Decide whether an incoming event is valid or duplicate.
- Own event FIFO or deduplication.
- Independently create a service session.
- Override canonical vehicle state transitions.
- Block cleanup while an animation is playing.
- Allow late animation callbacks to mutate terminal lifecycle state.

Detailed lifecycle behavior remains governed by P1-06 and P1-07. Event-to-scene integration remains governed by P1-09.

## 5. Character behavior boundary

This package does not define individual mechanic personalities, catchphrases, roasting style, emotional reactions, detailed gestures, or dialogue choreography. These are reserved for a separate character/behavior planning document so Project Owner ideas can be captured without silently expanding this functional scene specification.

## 6. Verification criteria

P1-02 is ready when:
1. Garage scene launches locally.
2. Approved overall composition is recognizable.
3. Vehicle service area and host/UI regions are visually clear.
3a. Temporary mechanic placeholders, when shown, do not imply that all three positions are permanently occupied.
4. Temporary geometry is sufficient to validate the functional vehicle path.
5. Scene presentation follows lifecycle-owned state.
6. Scene operation does not depend on TikTok LIVE, AI/TTS provider, backend, or network.
7. No final asset or character behavior policy is implied.

## 7. Out of scope / PENDING

Final art assets, detailed character behavior, animation choreography, camera polish, final UI design, production rendering, asset pipeline, and visual performance thresholds remain outside this specification or PENDING.

## 8. Review and implementation gate

This is a review draft for the later full documentation audit. It does not authorize scene coding or asset production. Phase 1 remains HOLD until a separate explicit Project Owner instruction.

**Status:** REVIEW DRAFT — NOT APPROVED.  
**Implementation:** HOLD — no coding authorization.
