# BENGKEL LIVE — P1-10 ANDROID VALIDATION & RENDERER COMPARISON

**Document ID:** P1-10  
**Status:** REVIEW DRAFT — NOT APPROVED  
**Scope:** Core Prototype only  
**Implementation:** HOLD — no coding authorization  
**Governing decisions:** BL-033, BL-034, BL-037, BL-038, BL-039, BL-040, BL-045

## 1. Purpose

Define a repeatable plan to validate the bounded Core Prototype on Android and compare Godot Compatibility Renderer with Godot Mobile Renderer. This document defines evidence and test conditions only. It does not authorize implementation, establish performance thresholds, or select a final renderer.

## 2. Scope

Included:
- Verify the primary physical device and record its actual environment.
- Plan installation, launch, local simulation, and functional checks after implementation is separately authorized.
- Compare Compatibility and Mobile renderers under documented, as-consistent-as-practical conditions.
- Record functional, visual, stability, responsiveness, and resource observations.

Excluded:
- Production release, TikTok LIVE, production AI/TTS/backend, paid services, or deployment.
- Final renderer selection.
- New FPS, memory, thermal, battery, loading-time, or compatibility thresholds.
- Production asset pipeline or final graphics-quality policy.

## 3. Device baseline

Primary device: vivo Y19s. Reported specifications: 8 GB RAM and 256 GB storage. These are reported values, not independently verified measurements.

Before interpreting test results, record:
- Exact model/variant and region, if available.
- Chipset/SoC and GPU.
- Android version and build identifier.
- Display resolution and refresh-rate setting.
- Available storage at test time.
- Battery level, power mode, and thermal condition.
- Whether battery saver, game mode, or other performance-altering settings are active.

Unknown values must be marked NOT VERIFIED. Do not infer missing specifications from the device name.

## 4. Renderer comparison rules

- Compatibility Renderer remains the initial test baseline under BL-034.
- Mobile Renderer remains the comparison candidate.
- Final renderer selection remains PENDING.

For comparison:
1. Use the same repository revision, scene, assets, event fixtures, and test sequence.
2. Change only the renderer configuration and strictly necessary renderer-specific adjustments.
3. Record any workaround or content difference; do not call non-equivalent runs directly comparable.
4. Document device/environment conditions for each run.
5. Record crashes, freezes, rendering defects, missing materials, visual artifacts, input issues, and observable stalls.
6. Preserve build identity and evidence for each run.

No mandatory repeat count or numeric pass/fail threshold is established. Measurements may be collected as evidence, but thresholds and final renderer selection require a separate Project Owner decision.

## 5. On-device validation sequence

After explicit Phase 1 authorization and availability of a test build:
1. Install/deploy through the approved Android-first workflow.
2. Confirm app launch and garage scene presentation.
3. Run deterministic local simulator scenarios from P1-09.
4. Verify vehicle arrival, single-instance creation, canonical state progression, and scene presentation.
5. Verify duplicate protection, failure cleanup, and next-vehicle progression.
6. Verify stale/mismatched AI/TTS stub responses cannot alter lifecycle state.
7. Verify operation without network, TikTok LIVE, external backend, or AI/TTS provider.
8. Repeat relevant scenarios for the other renderer under comparable conditions.

This sequence does not authorize new recovery, timeout, persistence, or lifecycle behavior.

## 6. Evidence record

Each run records:
- Run ID/date, repository commit, build identifier, renderer.
- Device/environment details or NOT VERIFIED markers.
- Test scenario IDs and expected/observed outcomes.
- PASS / FAIL / BLOCKED / NOT RUN status.
- Crash, freeze, rendering, input, functional, and resource observations.
- Screenshots, recordings, logs, or profiler evidence where available.
- Deviations, workarounds, and comparability limitations.

Never include credentials, tokens, passwords, or private viewer data in evidence or commits.

## 7. Observation categories

Keep separate records for:
- Functional correctness against P1-09.
- Visual correctness and rendering artifacts.
- Stability and reproducibility.
- Observable responsiveness, without a new numeric target.
- Resource behavior where reliable measurement is available, without implying a threshold.
- Device compatibility and renderer-specific differences.

A single-device observation must not be generalized into a broad device-support claim.

## 8. Comparison report

The final report contains build/revision identity, device/environment record, scenario coverage, paired observations, defects, workarounds, comparison limitations, and a recommendation only if evidence supports one. Any recommendation must be labeled RECOMMENDATION — NOT APPROVED. Final renderer selection remains PENDING until separately approved by the Project Owner.

## 9. Acceptance criteria

P1-10 validation is complete when:
1. Actual device details are recorded or marked NOT VERIFIED.
2. Both renderer configurations are tested on the primary device, or inability to test one is documented.
3. Relevant P1-09 scenarios are run under comparable conditions.
4. Functional, visual, stability, responsiveness, and resource observations are separately recorded.
5. Defects are traceable to build, renderer, and scenario.
6. No unsupported threshold or final renderer decision is introduced.

## 10. PENDING / out of scope

Final renderer; numeric performance thresholds; minimum Android version; broad device matrix; production graphics settings; final asset pipeline; release signing/publication/deployment; process-death recovery; production integrations and paid services all remain outside this specification or PENDING.

## 11. Review and implementation gate

This is a review draft for the later full documentation audit. Review for consistency with BL-033/034/037/038/039/040/045. Do not select a renderer or establish thresholds. No code or implementation is authorized. Phase 1 remains HOLD until a separate explicit Project Owner instruction.

**Status:** REVIEW DRAFT — NOT APPROVED.  
**Implementation:** HOLD — no coding authorization.
