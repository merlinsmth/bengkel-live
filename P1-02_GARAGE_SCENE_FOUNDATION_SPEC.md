# BENGKEL LIVE — P1-02 GARAGE SCENE FOUNDATION SPECIFICATION

**Document ID:** P1-02  
**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT  
**Scope:** Core Prototype presentation only  
**Implementation:** AUTHORIZED under BL-046; placeholders only  
**Governing decisions:** BL-040, BL-044, BL-045

## 1. Purpose

Define the minimum observable garage scene required to validate the Core Prototype vehicle flow. The scene is a functional presentation baseline, not final art direction or a complete character behavior/animation specification.

## 2. Current owner visual direction

For the functional Core Prototype, use simple geometry while preserving this current layout direction:
- Modern semi-outdoor pit-garage aesthetic beside an ordinary public road; this is not a racing circuit, pit lane, paddock, or grandstand environment.
- Warm late-afternoon/sunset lighting, with garage lights beginning to turn on; colorful stylized presentation.
- Elevated three-quarter game camera, slightly above character height, looking diagonally into the garage. Do not use a pure side view, top-down view, bird's-eye view, or CCTV framing.
- Main service bay and vehicle remain the visual focus.
- RONNN/host region is at the bottom-right; reserve bottom-left for TikTok-style comments. In the prototype these may be simple local placeholders.
- No public road directly in front of the garage. Vehicle access uses the rear/side access road: enter through the designated rear/right-side entrance, move into the service bay, then leave through the separate exit route toward the public road (preferred building-side separation: entrance right, exit left). Keep traffic and staging out of the foreground; do not show a long visible queue.
- Up to three temporary donor-backed mechanic positions may be represented, but remain empty unless explicitly simulated as occupied. Do not imply permanent background mechanic NPCs.
- Character style is semi-chibi 3D; placeholder geometry is acceptable for the first trial.
- These visual directions guide scene composition only and do not approve final art assets, production rendering, or a final UI.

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

Phase 1 Core Prototype implementation is authorized under BL-046. The first implementation may use primitive geometry and minimal placeholder UI to validate the garage scene and vehicle path. This does not authorize final asset production, complete character animation, production rendering, or production UI.

**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT.  
**Implementation:** AUTHORIZED under BL-046, within the bounded Core Prototype scope.
