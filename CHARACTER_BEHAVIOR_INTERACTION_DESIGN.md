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
- The garage has up to three temporary mechanic positions in the work area behind/around RONNN and the vehicle; these are not permanently occupied by fixed NPC crew.
- Characters use a semi-chibi 3D visual direction.
- The workshop is bright, colorful, and designed as an entertaining roadside garage.
- Dialogue is in Indonesian.
- Characters should not all speak simultaneously; dialogue queue and cooldown are part of the planned interaction approach.
- Roasting focuses on vehicle condition rather than insulting the viewer.
- Eligible donors can occupy one of up to three temporary mechanic positions as AI-controlled characters named after their usernames. Their active period is temporary (the current concept is approximately three minutes). When a mechanic's time expires, that character leaves; the position may be filled by the next eligible donor. If no eligible donor is available, the mechanic positions remain empty—there is no permanent background mechanic crew. Exact eligibility, queueing, timer behavior, replacement order, and runtime capacity policy remain to be specified and approved.

These points are recorded as existing project context, not as a complete behavior specification.

## 4. Character Behavior Profiles — To Be Defined

### 4.1 RONNN — Main Host

Established role:
- Main host and viewer-facing presenter.
- Reads comments and guides the audience through the workshop show.

Owner-provided direction:
- RONNN is playful, likes joking, and is friendly and energetic (ramah dan heboh).

Open design fields:
- Speaking rhythm and vocabulary: **TBD**
- Signature phrases / catchphrases: **TBD**
- Humor and roasting intensity: **TBD**
- Reactions to ordinary, unusual, expensive, damaged, or impressive vehicles: **TBD**
- How RONNN hands conversation to mechanics: **TBD**
- How RONNN handles quiet periods, busy periods, and conflicting audience input: **TBD**
- Selective spoken gift acknowledgements and periodic random comment reading are owner-directed behavior; exact cadence and selection policy remain **TBD**.
- Specific idle animation set and variation rules: **TBD**

### 4.2 Temporary Mechanic Position 1 — Occupant Profile TBD

### 4.3 Temporary Mechanic Position 2 — Occupant Profile TBD

### 4.4 Temporary Mechanic Position 3 — Occupant Profile TBD

Each position is occupied only while an eligible donor-backed mechanic is active. The three positions define the visual/interaction capacity of the concept, not three permanent named NPCs. The occupant's TikTok username supplies the character name and is displayed above the character's head. Personality variations, specialties, dialogue style, gestures, and reactions remain **TBD**.

### 4.5 Viewer-Summoned Temporary Mechanic

**Project Owner direction — non-speaking role:**
- Temporary donor-backed mechanics (MAGANG) do not speak. They must not generate spoken dialogue, voice lines, TTS, or independent verbal commentary.
- Their communication is entirely non-verbal: facial expressions, gestures, nods, pointing, reactions, and work animations. Examples include showing confusion at a vehicle problem, pointing out a damaged part, giving a thumbs-up, or reacting with surprise.
- RONNN remains the sole primary speaking host and carries the main spoken interaction with viewers. This keeps the show understandable and prevents the host's dialogue workload from multiplying across several speaking mechanics.
- Non-verbal reactions must still be coordinated with RONNN and the vehicle activity so the screen does not become visually noisy. Mechanics should not all perform attention-grabbing gestures at once.
- This restriction applies to temporary MAGANG mechanics; it does not establish a speaking role for any future permanent character.

Concept clarified by the Project Owner:
- Character is associated with the eligible donor's username.
- AI-controlled while active.
- Current concept duration is approximately three minutes; exact duration behavior remains to be finalized.
- Up to three temporary donor-backed mechanic positions can be occupied.
- When a mechanic's time expires, that character leaves and the next eligible donor may take the open position.
- If there is no eligible donor, no mechanic occupies the positions; the scene must not show permanent substitute mechanics behind RONNN.

Open design fields:
- Eligibility requirements for a donor: **TBD**
- Whether eligible donors wait in a replacement queue and how its order is determined: **TBD**
- Entry direction: temporary mechanics enter the scene from the right side of the screen.
- A clearly visible TikTok username label appears above each temporary mechanic's head so viewers can immediately identify the donor-backed character.
- Username label treatment should be visually striking (for example, glow, frame, emblem, or other decorative effects) while remaining readable and not obscuring the character or vehicle.
- The username label may have visual ornament tiers or effects related to the donor's gift contribution. The exact gift-to-ornament mapping, thresholds, duration, and visual rules remain **TBD** and must not be assumed as approved.
- How RONNN welcomes and interacts with the temporary mechanic: **TBD**
- Allowed dialogue and behavior boundaries: **TBD**
- How remaining active time is communicated: **TBD**
- Farewell, exit, and replacement choreography: when an active period expires, the mechanic should finish or safely pause the current interaction, turn toward the audience/camera, give a clear friendly farewell wave, then turn and walk out toward the **left side of the screen**. The character should continue along a designated safe exit route until fully off-screen; do not simply disappear while still visible. If multiple mechanics expire together, stagger their farewell/exit starts so they do not crowd or overlap one another. Exact animation timing remains **TBD**.
- Exit-path safety: the route must be planned around the vehicle, work equipment, desks, walls, and other solid scene objects. Prefer a dedicated walkable exit corridor along the scene perimeter, with collision-aware pathfinding or validated waypoints. Characters must not walk through or clip into solid objects. If the route is temporarily blocked, the mechanic should wait at a safe spot and re-route when possible rather than forcing a straight-line walk, teleporting through an obstacle, or crossing the vehicle/service area. Exact navigation implementation remains **TBD**.
- Behavior when all three positions are occupied: **TBD — policy remains pending**

## 5. Interaction and Show Beats

The following are planning categories, not finalized scripts:

1. Vehicle arrival and first impression.
2. Host greeting and vehicle introduction.
3. Mechanics inspect the vehicle.
4. Diagnosis, disagreement, or humorous discovery.
5. Repair activity and visual reactions.
6. Repair completion and reveal.
7. Viewer comment or selected gift reaction; RONNN may periodically read a suitable random comment independently of gift events.
8. Temporary mechanic arrival, participation, and departure.
9. Quiet-period behavior when no new vehicle or event arrives, including how RONNN stays lively without repeating a single idle loop and how empty mechanic positions are presented.
10. Recovery behavior when a dialogue or animation cannot be delivered.

For each beat, define: trigger, speaking character, optional supporting characters, dialogue intent, gesture/animation, duration target (if later approved), interruption rule, and fallback behavior.

## 6. Dialogue, Turn-Taking, and Safety

- Indonesian is the established dialogue language.
- RONNN is the sole primary speaking host; temporary MAGANG mechanics are non-speaking and communicate through coordinated non-verbal actions only.
- Avoid simultaneous dialogue that makes the show difficult to follow.
- Preserve the planned dialogue queue/cooldown concept; exact runtime values remain unspecified.
- Roasting targets the vehicle, its condition, or fictional workshop situations—not the viewer's identity, personal traits, or username.
- Viewer-provided text and usernames must be treated as untrusted input and filtered according to a separately approved policy.
- Do not invent factual claims about a real viewer.
- Define fallback/short reactions for unavailable AI/TTS without blocking the vehicle simulation; exact implementation belongs to the relevant technical design and remains outside this behavior draft.

## 7. Role Badges, Username Labels, and Visual Recognition

- Every character, including RONNN, should have a distinct role badge displayed below the character's name/username.
- RONNN's example role badge: **MEKANIK & HOST**.
- Temporary donor-backed mechanics all use the role badge: **MAGANG**. Gift contribution should be represented through username-label ornaments/effects rather than changing the role title, keeping the role system consistent and immediately understandable.
- The badge should make each character's role immediately understandable without relying on dialogue.
- Username/name labels sit above the character's head; role badges sit below the name label. Keep both readable at the intended mobile viewing scale.
- Temporary mechanic username ornaments may visually reflect gift contribution, but the exact tier system and mapping are still **TBD**.

### 7.2 Gift-to-Vehicle Reward Rules — Owner Proposal

Project Owner direction:
- Small gifts (for example, a 1-coin Rose) do not each spawn a vehicle immediately. The audience must see a clear on-screen guide explaining the conversion rule, such as **5 Roses = 1 basic vehicle** (5 coins).
- Repeated small gifts use milestone-based accumulation. Under the current example, the first 20 accumulated coins from small gifts can produce one basic vehicle for each 5 coins (four basic vehicles total). After that initial segment, no additional vehicle is spawned until later milestones are reached, with 50 and 100 accumulated coins given as examples.
- A single high-value gift that independently meets a vehicle tier should trigger an immediate vehicle reward based on that gift's value; it should not have to wait for the small-gift accumulation milestones.
- Every spawned vehicle receives the sender's username, profile image, and the appropriate vehicle/nameplate presentation described in §7.1.

Important design constraints and unresolved rules:
- The examples above are owner-provided direction, not a finalized economy table. Exact small-gift thresholds, milestone progression after 20 coins, high-value gift tiers, and vehicle/nameplate mappings remain **TBD**.
- The system must prevent the same gift value/event from being rewarded twice through both the direct high-value path and the small-gift accumulation path.
- The design must define how accumulation is scoped to a sender, how it resets or persists, how simultaneous gifts are ordered, and how gifts arriving while that sender already has a vehicle in service are handled. These rules remain **TBD**.
- The audience-facing guide must explain progress and the next reward milestone clearly, without promising an unapproved threshold.
- Repeated small gifts must not flood the garage or bypass the vehicle queue/capacity policy. Runtime capacity and overflow behavior remain pending.
- This section does not authorize production gift integrations or establish production coin-value policy.

### 7.1 Vehicle Owner Identity and Gift-Tier Presentation

Project Owner direction:
- The vehicle must continuously display the identity of the person who sent the gift while that vehicle remains in the garage/service scene.
- Display a visible owner nameplate above the vehicle, paired with the sender's profile picture/avatar.
- The nameplate and profile picture should remain visually associated with the correct vehicle as it moves through the scene. They must not obscure the vehicle, mechanics, repair actions, or important LIVE interface elements.
- The gift coin amount determines the presentation tier: both the nameplate style/type and the vehicle model are selected according to the contribution tier.
- **Vehicles within the same gift tier should have multiple visual variants**, such as different body styles, silhouettes, trims, or paint colors. For example, two separate 100-coin rewards may produce different-looking vehicles while remaining in the same reward class.
- Same-tier visual variation must not silently change the reward's underlying value: vehicles in the same tier should remain equivalent under the tier's approved reward rules (such as visit duration and other applicable treatment), even when their body or color differs.
- The owner identity should remain visible throughout the vehicle's garage visit, not only during its entrance or completion moment.

Design safeguards and open details:
- The nameplate should present the sender's username clearly; the profile image should be placed within or beside the plate in a consistent layout.
- Higher contribution tiers may receive more elaborate plate treatments and different vehicle models, but every tier must remain readable and visually compatible with the bright, colorful garage.
- Exact coin thresholds, tier count/names, plate designs, the number and selection rules for same-tier vehicle variants, vehicle catalogue/mapping, duplicate-gift aggregation rules, and any duration or stacking rules are **TBD**. Do not invent thresholds or imply that a proposed mapping is approved.
- The avatar source, availability/fallback when a profile image cannot be loaded, image moderation, and username safety/length handling require separate specification.
- Vehicle model selection must not change vehicle gameplay/state-machine behavior or bypass event validation and lifecycle rules.
- If multiple owner labels are visible at once, maintain clear separation and avoid overlap with mechanic nameplates and other UI.


### 7.3 Gift Acknowledgement and Supporter Visibility — Owner Direction

The Project Owner wants viewers who send small gifts to receive visible recognition even when their gift does not immediately produce a vehicle. The purpose is to make participation feel appreciated and give small-gift supporters a chance to be seen, rather than reserving all on-screen recognition for high-value gifts.

**Additional Project Owner direction — selective gift callouts and periodic comment reading:**
- RONNN must not loudly announce or verbally thank every small/low-value gift individually. Some low-value gift events may receive only a compact visual acknowledgement, be grouped with other gifts, or receive no individual spoken callout.
- Spoken gift acknowledgements should be selective and proportionate. Avoid making the host sound like a continuous donation announcer or allowing gift events to dominate the show.
- RONNN should periodically read a randomly selected suitable viewer comment to keep the conversation lively even when gifts are not arriving. Comment reading is a separate interaction stream from gift acknowledgement.
- Comment selection should draw from eligible recent comments, avoid repeatedly choosing the same viewer when practical, and skip content that is empty, unsafe, abusive, irrelevant, or otherwise unsuitable for reading aloud.
- The cadence for comment reading should feel natural and leave room for vehicle inspection, repair narration, premium showcases, and character banter. The exact interval, selection/fairness rules, moderation policy, and dialogue scheduling values remain **TBD**; do not invent a fixed number of seconds as an approved rule.
- When several gifts, comments, or vehicle events arrive close together, RONNN should prioritize the live scene and use a controlled dialogue schedule rather than trying to speak every event immediately.

Planned acknowledgement layers:

The Project Owner wants viewers who send small gifts to receive visible recognition even when their gift does not immediately produce a vehicle. The purpose is to make participation feel appreciated and give small-gift supporters a chance to be seen, rather than reserving all on-screen recognition for high-value gifts.

Planned acknowledgement layers:
- **Gift acknowledgement:** a valid gift can trigger a brief on-screen acknowledgement showing the sender's username and profile image. The presentation should be noticeable but must not cover the vehicle, mechanics, owner nameplates, or important LIVE interface elements.
- **Recent Supporters panel:** maintain a visible supporter area that rotates or refreshes to give recent contributors—including viewers sending small gifts—opportunities to appear. Do not design it as a high-value-only leaderboard.
- **RONNN reaction:** selected gift events may trigger a short, varied host reaction (for example, a brief spoken thank-you, glance, wave, or celebratory gesture). Many small gifts may receive visual/grouped acknowledgement without a spoken callout. Reactions must respect dialogue/animation scheduling so they do not all fire simultaneously or interrupt critical vehicle actions.
- **Vehicle reward remains separate:** acknowledgement does not itself grant a vehicle. Vehicle rewards continue to follow the separate small-gift accumulation and high-value direct-reward rules in §7.2.

Readability and fairness safeguards:
- Repeated small gifts should still contribute to the sender's applicable accumulation rules, while acknowledgement presentation may be grouped, rotated, or rate-limited to avoid flooding the screen.
- The system should avoid letting one rapid burst monopolize the entire Recent Supporters panel; rotation should provide reasonable visibility to multiple contributors.
- Do not promise that every individual gift will produce a full-screen alert or a vehicle. The audience-facing wording must clearly distinguish acknowledgement from vehicle rewards.
- The exact acknowledgement duration, grouping window, display cooldown, panel capacity, rotation/fairness algorithm, profile-image fallback, RONNN's spoken gift-callout frequency, comment-reading interval, comment selection rules, and comment moderation policy remain **TBD**.
- Usernames and profile images are untrusted external content and require safe display/fallback handling under separately specified rules.
- This is a design proposal only; it does not authorize TikTok LIVE integration or establish production gift-event policies.


### 7.4 Vehicle Visit Duration by Gift Tier — Owner Proposal

Project Owner proposal:
- A vehicle's time in the garage/service scene should be determined by the gift's coin tier.
- Higher-value gift tiers may receive a longer vehicle visit, making the reward feel proportionate to the contribution.
- Example for discussion only: a top-tier gift worth thousands of coins could spawn a hypercar/supercar with an approximately 20-second garage visit.
- The vehicle's model, owner nameplate, profile image, and visit duration should be treated as one coherent reward presentation for that gift.

Open design and operational questions:
- The example of approximately 20 seconds is not a finalized duration or production rule.
- Exact coin thresholds, vehicle tiers, visit durations, whether duration means total scene presence or active service/showcase time, and how the vehicle proceeds through arrival, inspection, repair, and departure remain **TBD**.
- Duration must not cause abrupt deletion, skip required lifecycle cleanup, or interrupt a vehicle action unsafely. The scene should provide a clear completion/exit beat when the visit ends.
- The design must consider queueing and fairness so a long premium vehicle visit does not indefinitely block other viewers' vehicles. Queue capacity, overflow, priority, and scheduling policies remain **PENDING**.
- If the same sender earns multiple vehicle rewards while one is already present or queued, handling remains **TBD** and must not be inferred from this proposal.
- This is planning-only and does not establish production coin policy, runtime limits, or authorization for implementation/integration.


### 7.5 Tier-Scaled Vehicle Attention and Showcase — Owner Direction

Project Owner confirms that higher-tier vehicles should receive visibly greater attention from RONNN and the mechanics so that viewers who spend more feel meaningfully appreciated.

Proposed presentation:
- Every vehicle, regardless of tier, receives a clear welcome, owner recognition, and a basic inspection/reaction. Lower-tier contributors must not be ignored or made to feel unwelcome.
- Higher gift tiers may receive progressively richer presentation: more distinctive entrance/reveal, additional host commentary, more detailed mechanic inspection, stronger expressions of surprise or admiration, special gestures, and a more memorable showcase.
- Character facial expressions and gestures should have multiple suitable variants rather than one fixed reaction per tier. The selected reaction may reflect the vehicle's body style, color, distinctive features, and gift tier, while remaining consistent with each character's personality and the show's tone.
- Vehicles of the same gift tier may differ in body style or color, and character reactions may vary accordingly; these visual and performance variations must not make one same-tier reward objectively superior to another.
- Premium and top-tier vehicles (for example, a supercar or hypercar) should feel like a special event in the garage. RONNN and available mechanics may pause their ordinary banter to acknowledge the vehicle, admire distinctive details, and deliver tier-appropriate reactions.
- The vehicle's tier, owner nameplate/profile image, visit duration, and attention/showcase treatment should feel like one coherent reward.
- The additional attention should be entertaining and proportionate, not a guarantee of an exact number of spoken lines or uninterrupted exclusive screen time.

Fairness and scheduling safeguards:
- Tier-scaled attention must not erase basic recognition for small-gift vehicles or prevent other viewers from receiving turns.
- Longer premium showcases must be bounded by the vehicle's approved visit duration and must not indefinitely block the vehicle queue.
- Dialogue and animation scheduling must prevent characters from speaking or reacting all at once; critical vehicle actions and safe lifecycle transitions take precedence.
- Avoid insulting, shaming, or dismissing lower-tier contributors. The humor and excitement should celebrate the vehicle and the contribution without demeaning other viewers.
- Exact reaction sets, dialogue counts, showcase choreography, attention duration, and scheduling/queue priority remain **TBD** pending design review.
- This is a working design direction only; it does not approve production gift thresholds, runtime policies, or implementation.

## 8. Animation and Expression Library — To Be Defined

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
- Expiry farewell: face the audience, wave, turn, and walk left along a collision-safe exit route.

RONNN's idle behavior must not rely on one monotonous looping animation. Plan a varied pool of short idle actions (for example: shifting posture, looking toward the LIVE screen, checking the wrench, reacting to chat, stretching, small celebratory motions, or glancing toward the service area), with natural pauses and context-sensitive selection. These are examples for design exploration, not finalized animation requirements. Specific animation names, rigs, assets, timing, selection logic, and technical implementation are **TBD**.

## 9. Character Consistency and Review Criteria

A future review should verify:
- Each regular character is distinguishable without name labels.
- Dialogue voice and reactions remain consistent with the approved profile.
- Character banter does not overwhelm the host or obscure the vehicle action.
- Viewer-facing humor remains playful and vehicle-focused.
- Temporary donor-backed mechanics enter from the right, display a readable TikTok username above the head, and show a role badge below the name.
- Username ornament effects remain legible and do not obscure gameplay or the character.
- Temporary donor-backed mechanics fit the show without breaking scene readability; empty positions are valid when no eligible donor is available.
- Expiring mechanics visibly say goodbye with a farewell wave, then leave toward screen-left using a safe route that avoids the vehicle and all solid props; simultaneous departures are staggered to prevent character overlap.
- Exit navigation never allows a character to pass through solid objects or cut across an occupied vehicle/service footprint; blocked routes trigger waiting and re-routing.
- RONNN's idle animation variety feels lively and avoids obvious monotonous repetition.
- Character behavior does not bypass technical event/lifecycle ownership or pending production policies.

## 10. Open Decisions

RONNN's playful, friendly, energetic personality direction and the temporary donor-backed mechanic occupancy model are Project Owner design inputs captured in this working draft. Detailed behavior, donor eligibility, replacement queue/order, exact timer semantics, production capacity, slot-full policy, and gift-to-username-ornament mapping, gift coin thresholds for vehicle/nameplate tiers, the vehicle-model catalogue/mapping, and the complete small-gift accumulation/high-value direct-reward schedule are not yet finalized or approved.

Record future decisions in the appropriate project decision process. Do not silently convert proposals in this document into approved requirements.

## 11. Implementation Gate

**Phase 1 implementation remains HOLD.**

This document is planning-only. It does not authorize coding, asset production, animation implementation, AI/TTS integration, TikTok LIVE integration, or paid services.

The document must be reviewed and explicitly approved through the project's governance process before any implementation work based on it begins.

## 12. Owner Input Needed

The Project Owner is invited to contribute ideas for:
- RONNN's hosting style, catchphrases, and detailed comedic behavior.
- RONNN's varied idle animation ideas and contextual triggers.
- The three temporary mechanics' contrasting non-verbal personalities, expressions, and gesture styles.
- Catchphrases, roasting styles, and comedic boundaries.
- Signature gestures, facial expressions, and recurring jokes.
- How mechanics react to different vehicle types and conditions.
- How viewer-summoned mechanics join, interact, and leave.

These inputs should be captured before the profiles and interaction beats are finalized.
