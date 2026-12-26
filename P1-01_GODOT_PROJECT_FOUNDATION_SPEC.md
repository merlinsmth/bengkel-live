# BENGKEL LIVE — P1-01 GODOT PROJECT FOUNDATION SPECIFICATION

**Document ID:** P1-01  
**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT  
**Scope:** Core Prototype only  
**Implementation:** AUTHORIZED under BL-046; bounded to the approved Core Prototype scope  
**Governing decisions:** BL-033, BL-037, BL-038, BL-039, BL-040, BL-045

## 1. Purpose

Define the minimum project-foundation outcomes required before building the Core Prototype scene and local simulator. This is a behavior and verification specification, not a prescribed repository layout or code architecture.

## 2. Approved boundaries

- Engine: Godot 4, Core Prototype only.
- Language: GDScript, Core Prototype only.
- Asset exchange: GLB, Core Prototype only.
- Workflow: Android-first; limited external tools/CI may support asset production and validation.
- Initial renderer test baseline: Compatibility Renderer; Mobile Renderer remains comparison candidate.
- Primary physical validation device: vivo Y19s; reported RAM/storage are not a substitute for device verification.

No final renderer, production asset pipeline, plugin, backend, or production deployment technology is selected.

## 3. Foundation requirements

The project foundation must:
1. Be identifiable as the BENGKEL LIVE Core Prototype and remain within the authorized scope.
2. Open in the approved Godot 4 environment without requiring production credentials or external services.
3. Use GDScript for prototype logic.
4. Keep project settings and dependencies understandable and traceable.
5. Support temporary primitive geometry for functional scene validation under BL-044.
6. Preserve GLB as the approved 3D asset exchange format; primitive geometry does not replace it.
7. Keep local simulation independent from TikTok LIVE, production AI/TTS, and backend services.
8. Avoid embedding secrets, access tokens, passwords, or paid-service credentials.
9. Support Android build and physical-device validation after Phase 1 is explicitly opened.
10. Preserve the ability to compare the two approved renderer configurations without declaring a final renderer.

## 4. Project organization

The implementation team may propose a folder/file organization when Phase 1 begins. This specification does not mandate exact directory names, class names, autoloads, scene-tree structure, plugin choices, or dependency-injection patterns.

Any proposed structure must make it possible to locate and review:
- Project configuration and startup scene.
- Garage presentation scene and temporary assets.
- Event contract and local simulator.
- FIFO and duplicate-protection responsibilities.
- Vehicle lifecycle and cleanup responsibilities.
- Correlation/stale-response test support.
- Test fixtures and Android validation evidence.

Do not add production-only modules or unused connector integrations.

## 5. Verification criteria

P1-01 foundation is ready when:
1. The project opens in the approved Godot 4 environment.
2. The configured scripting language is GDScript.
3. A minimal startup path is identifiable and documented.
4. The project can be prepared for Android export without production credentials.
5. Renderer configuration can be switched for controlled comparison.
6. Temporary primitive assets can be used without being mistaken for final art.
7. No production connector, paid service, or secret is required.
8. The bounded Core Prototype scope and BL-046 implementation authorization are visible in project documentation.

## 6. Out of scope / PENDING

Final renderer, production architecture, plugin selection, final asset pipeline, production signing/release process, paid tools/services, live connectors, provider choices, performance thresholds, and broader device support remain outside this specification or PENDING.

## 7. Review and implementation gate

Phase 1 Core Prototype implementation has been explicitly authorized by the Project Owner under BL-046 (2026-12-26). This specification remains a review draft and does not expand the authorized scope. The implementation team may establish the minimal Godot project foundation needed for the bounded prototype; unresolved architecture choices must remain minimal, documented, and reversible.

**Status:** IMPLEMENTATION BASELINE — REVIEW DRAFT.  
**Implementation:** AUTHORIZED under BL-046, within the Core Prototype scope and exclusions.
