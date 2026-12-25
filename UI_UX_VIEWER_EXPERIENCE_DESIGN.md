# BENGKEL LIVE — UI/UX & VIEWER EXPERIENCE DESIGN

**Document ID:** BL-UX-001  
**Status:** WORKING DRAFT — NOT APPROVED  
**Scope:** Viewer-facing experience, screen information hierarchy, UI behavior, and visual-design planning  
**Implementation status:** NOT AUTHORIZED — Phase 1 remains HOLD

## 1. Purpose

Define the viewer-facing experience and UI planning baseline for BENGKEL LIVE before final visual production or implementation. The document identifies what viewers need to understand, what the screen must communicate, and how UI elements should coexist with the 3D garage scene.

This is a planning document. It does not approve final UI artwork, production assets, runtime limits, monetization rules, or implementation.

## 2. Design Principles

1. The vehicle and its current action remain the primary visual focus.
2. A viewer should understand how to participate without needing a long explanation.
3. Important information must remain readable on a phone-sized LIVE screen.
4. UI must not cover vehicle details, character faces, repair actions, or owner identity.
5. Small contributors must remain visible and appreciated; recognition is not reserved only for high-value gifts.
6. Gift reward, supporter acknowledgement, and temporary mechanic eligibility are distinct concepts and must not be visually conflated.
7. Use progressive disclosure: show essential information first and secondary detail only when useful.
8. Motion and notifications should be restrained, coordinated, and non-disruptive.
9. Do not recreate platform-native LIVE indicators or information already supplied by TikTok (including the LIVE badge and viewer count). Reserve custom UI for BENGKEL LIVE-specific information.
10. Account for platform overlays, device aspect ratios, and safe areas; verify the actual broadcast layout before final placement.
11. UI must remain understandable when avatars, network data, AI dialogue, or optional visual effects are unavailable.

## 3. Viewer Experience Flow

The experience should be designed around these viewer states:

1. **Join / first impression:** viewer immediately recognizes a colorful virtual garage, RONNN as host, the service area, and the way to participate.
2. **Understand participation:** a concise on-screen guide explains the current gift-to-reward concept without promising unapproved thresholds.
3. **Send gift / interact:** viewer receives proportionate acknowledgement; the interface distinguishes acknowledgement from a vehicle reward.
4. **Vehicle waiting:** owner identity and queue/waiting status are communicated clearly when applicable.
5. **Vehicle arrival:** the vehicle and its owner are visually introduced without obscuring the scene.
6. **Inspection / service:** viewers can tell what the mechanics are doing and whose vehicle is being handled.
7. **Premium showcase:** higher-tier presentation may receive stronger visual emphasis while preserving baseline recognition for every vehicle.
8. **Completion / departure:** viewers can understand that the service visit is complete and the scene is ready for the next vehicle.
9. **Quiet period / recovery:** the screen remains lively and informative without excessive repeated prompts when no event is arriving or a service is unavailable.

Exact copy, durations, queue policy, gift thresholds, and runtime behavior remain TBD.

## 4. Screen Information Architecture

The following are candidate information groups, not final positions or dimensions:

### 4.1 Main 3D Stage
- RONNN and host desk.
- Central service area and current vehicle.
- Temporary donor-backed mechanic positions (up to three, and visibly empty when unoccupied).
- Vehicle entrance and departure paths.
- Character and vehicle nameplates.

### 4.2 LIVE Activity and Supporter Recognition
- Gift acknowledgements and Recent Supporters, presented as compact BENGKEL LIVE-specific elements.
- A compact Top 3 Supporters area may communicate the proposed donor ranking associated with temporary MAGANG mechanic opportunities. It should be visually grouped with supporter recognition rather than introduced as a large standalone panel.
- The Top 3 area must not imply finalized ranking windows, tie-break rules, eligibility thresholds, slot replacement behavior, or guaranteed active occupancy until those policies are approved.
- Selected comments or chat highlights only if they are not already clearly available through TikTok's native LIVE interface and add a distinct in-game purpose.
- Important BENGKEL LIVE event/status messages when needed.
- Do not add a custom LIVE badge, viewer-count display, or duplicate platform status indicators.

### 4.3 Persistent Compact Gift / Reward Guide
- Keep one small, clearly titled guide panel visible throughout LIVE to explain the basic gift-to-vehicle relationship.
- Keep the guide concise: show only a few useful examples or the currently relevant next milestone, not the full gift catalogue.
- Clearly distinguish small-gift accumulation from direct high-value vehicle rewards.
- Show personal/current progress only when the applicable rules have been finalized.
- Keep the guide persistently visible throughout LIVE. It must be simple, compact, and immediately understandable rather than collapsible or hidden. Use a small number of examples and concise labels; do not turn it into a full gift catalogue.
- Temporary mechanic participation explanation only after eligibility and slot policies are approved.

### 4.4 Vehicle Information
- Owner username and profile image.
- Vehicle class/model presentation.
- Service state or short status label when useful.
- Queue/waiting indication when applicable.

Avoid displaying every possible detail simultaneously. The final layout should prioritize the current vehicle, owner identity, host, and essential participation guidance.

### 4.5 Initial Information Priority

Use this as the starting hierarchy for wireframe review, not a final fixed layout:
1. **Primary stage:** current vehicle and its action, with its owner identity clearly attached.
2. **Host and character context:** RONNN and any active temporary donor mechanics; empty mechanic positions remain visually intentional.
3. **Participation clarity:** a persistent, compact gift/reward guide explaining how viewers can contribute, without implying unapproved gift thresholds.
4. **LIVE recognition:** gift acknowledgement, Recent Supporters, and a compact Top 3 Supporters / MAGANG explainer, visible but secondary to the current vehicle.
5. **Secondary activity:** compact gift/reward guidance, supporter recognition, and any necessary selected activity; condense, rotate, or temporarily hide these when the screen is busy.

Platform-native LIVE controls are outside the BENGKEL LIVE custom UI inventory. Do not duplicate TikTok's LIVE indicator, viewer count, or equivalent platform status information. Verify the actual platform overlay and safe areas before placing custom panels.

## 5. Mobile Readability and Layout Constraints

- Design for portrait mobile viewing as the primary presentation assumption, subject to confirmation against the actual LIVE setup.
- Keep important text short, high-contrast, and readable at reduced stream size.
- Establish safe zones around platform-provided controls and overlays. Do not recreate those controls inside the game UI.
- Avoid placing owner nameplates, usernames, or role badges where they overlap character heads, vehicle silhouettes, or one another.
- Use bounded text lengths and fallback presentation for long usernames; exact limits and truncation rules remain TBD.
- Profile images need a neutral fallback when unavailable or invalid.
- Provide visual hierarchy through size, placement, contrast, and restrained motion—not by making every notification equally prominent.
- Test the layout at multiple aspect ratios and reduced preview sizes before finalizing.

## 6. Notification and Attention Rules

- Gift acknowledgement should be brief and should not automatically imply a vehicle reward.
- Recent Supporters should rotate fairly and include small-gift contributors.
- Multiple rapid events should be grouped, queued, or summarized rather than flooding the screen.
- A premium vehicle may receive a stronger entrance/showcase treatment, but the effect must not hide other essential LIVE information.
- Only one or a small number of elements should demand strong attention at the same time.
- Notification priority, grouping windows, display durations, and rate limits remain TBD and require separate approval where they affect runtime policy.

## 7. Visual System to Define

The visual-design phase should establish:
- Color palette and semantic colors for neutral information, success, warning, and unavailable states.
- Typography scale and minimum readable sizes.
- Panel, card, badge, icon, and notification styles.
- Vehicle owner nameplate variants by approved tier.
- Same-tier vehicle model/body/color variation rules.
- Role badges: RONNN uses MEKANIK & HOST; temporary donor mechanics use MAGANG.
- Gift and supporter visual language.
- Motion principles for entrances, highlights, transitions, and dismissals.
- Avatar fallback and missing-data states.
- Accessibility/readability rules for contrast, color dependence, and motion intensity.

Exact palette, fonts, icon set, dimensions, and final artwork are TBD.

## 8. Required Screen States and Edge Cases

Design a visible state for each relevant case:
- No vehicle currently in service.
- Vehicle arriving, waiting, being inspected, being serviced, and leaving.
- Multiple vehicles waiting, subject to a future approved queue policy.
- Gift acknowledged but no vehicle reward triggered.
- Small-gift progress advancing toward a milestone.
- Direct high-value vehicle reward.
- Recent Supporters rotating during a busy LIVE session.
- No eligible temporary mechanic; positions remain empty.
- Temporary mechanic joining, active, nearing expiry, and leaving.
- Avatar unavailable; username too long; invalid or filtered display text.
- Event or connection interruption.
- AI/TTS unavailable while the visual simulation continues.
- UI notification suppressed, grouped, or delayed because of higher-priority activity.

These are design states, not approvals of the underlying operational policies.

For wireframe purposes, show the user-visible state without inventing an operational answer. For example, a waiting indicator may say that a vehicle is waiting, but must not display an exact queue position until queue ordering and capacity policies are approved.

## 9. Cross-Document Issues to Reconcile

- `PROJECT_ANCHOR.md` now distinguishes the initial 3–6 second concept from the newer tier-dependent visit proposal. The project must still define **service animation duration**, **showcase duration**, and **total vehicle visit duration** separately; no final values have been approved.
- `P1-02_GARAGE_SCENE_FOUNDATION_SPEC.md` now describes up to three temporary donor-backed mechanic positions, which may remain empty, and placeholder UI regions for owner identity, LIVE activity/supporters, and participation guidance.
- The approved composition uses a side-view camera and a central vehicle stage. UI overlays must preserve that visual priority and avoid obscuring the vehicle or characters.
- Gift thresholds, queue capacity/overflow, mechanic eligibility, Top 3 ranking period and tie-break rules, mechanic slot replacement behavior, production event policies, platform UI safe areas, and final display rules remain pending or require verification. This document must not silently settle them.

## 10. Deliverables and Recommended Sequence

1. **Experience map:** map viewer states and the information needed in each state.
2. **UI inventory and priority matrix:** list each panel, label, badge, notification, and fallback state, including purpose, importance, and whether it may be hidden or condensed.
3. **Low-fidelity wireframes:** rough portrait-screen layouts for (a) idle/first-join with the persistent compact gift guide and Top 3 Supporters / MAGANG explainer, (b) vehicle waiting and arrival, (c) normal service, (d) premium showcase, (e) gift acknowledgement and supporter rotation, and (f) busy/quiet or degraded states. Exclude TikTok-native LIVE indicators and viewer counts from every custom wireframe.
4. **Visual direction sheet:** colors, typography, component styles, nameplates, icons, and motion principles.
5. **Review against the 3D composition:** verify that UI does not collide with RONNN, mechanics, vehicles, or camera framing.
6. **Prototype validation plan:** after implementation is explicitly authorized, test readability and performance on the primary Android validation device and other representative screen sizes.

The first three deliverables are suitable for documentation and concept planning while Phase 1 remains HOLD. Final asset production, implementation, and runtime integration require their own authorization.

## 11. Open Questions

- Is the final LIVE presentation portrait-only, or must landscape/alternate layouts also be supported?
- Which platform-provided overlays occupy fixed or variable safe areas in the actual broadcast setup?
- How many recent comments and supporters should be visible at once?
- What is the final compact placement and visual relationship between the persistent gift/reward guide and the Top 3 Supporters / MAGANG explainer?
- How should waiting vehicles and queue position be represented once queue policy is approved?
- Which vehicle details should appear on the owner plate versus a separate status label?
- How much visual emphasis can premium showcases use without interrupting chat and supporter visibility?
- What reduced-motion and low-performance presentation options are needed?
- What exact copy explains small-gift milestones and direct high-value rewards after the economy rules are finalized?

## 12. Approval and Implementation Gate

This document is a working draft and requires review before being treated as an approved UI/UX specification.

**Phase 1 implementation remains HOLD.** This document does not authorize coding, final asset production, animation implementation, TikTok LIVE integration, AI/TTS production integration, or paid services.
