# Core Prototype Authorization

**Project:** BENGKEL LIVE  
**Authorization date:** 2026-12-25  
**Status:** APPROVED — scope authorization and Phase 1 implementation start (BL-046)

## Purpose

This document records the Project Owner's approval of the bounded Core Prototype scope. It does not authorize production implementation, production integrations, deployment, or spending on paid services.

## Approved technology choices (Core Prototype only)

- Godot 4 as the engine for the Core Prototype.
- GDScript as the programming language for the Core Prototype.
- GLB as the 3D asset exchange format for the Core Prototype.

These approvals are limited to the Core Prototype. They do not select a final renderer or establish the production asset pipeline.

## Approved prototype scope

The Core Prototype may cover:

1. A local event simulator; no live TikTok connection.
2. Basic event-envelope validation and a local dialogue/event queue. The Core Prototype queue uses deterministic FIFO for normal events; failure cleanup and session invalidation use a direct lifecycle path and must not be delayed by FIFO. No unapproved thresholds or production policies may be implemented.
3. Vehicle lifecycle and state-machine behavior.
4. Cleanup and recovery when a vehicle or event leaves an active state or fails. Cleanup must be idempotent, invalidate the active session, preserve consistent terminal vehicle state, and allow the next vehicle to proceed without waiting for the normal FIFO queue.
5. Local correlation/session identifiers and tests for stale asynchronous responses.
6. Android build and device testing, using vivo Y19s as the primary physical validation device (reported 8 GB RAM / 256 GB storage; remaining device details are subject to verification).
7. Comparison testing of Godot Compatibility and Mobile renderers; no final renderer selection is implied.
8. Local stubs or deterministic simulations for AI, TTS, and connector responses.
9. Temporary primitive 3D geometry for the initial scene and functional validation only; this does not approve final art assets or replace GLB as the approved asset exchange format.

Any temporary queue-capacity values are permitted only inside controlled test fixtures, clearly labeled TEST-ONLY. They are not runtime configuration, production capacity, or an overflow policy. The `tiktok_connector` source remains RESERVED/FUTURE and is not active in the Core Prototype. Username Sanitizer implementation is not part of the authorized prototype scope.

## Explicit exclusions

This authorization does not approve:

- A production TikTok LIVE connector or live account integration.
- Production AI or TTS backend integration, paid API usage, or provider selection.
- Full gift processing or gift-triggered mechanic activation.
- Hosting, deployment, or selection of production infrastructure/providers.
- Final renderer selection before device testing and a separate decision.
- A production-grade event validator.
- Unapproved queue thresholds, priorities, timeouts, retry rules, circuit breakers, or mechanic-slot policies.
- Any production release or expansion beyond the bounded prototype scope.

## Phase gate

This authorization covers **Phase 1 — Core Prototype & Local Simulator** only. Documentation and project-foundation work is the pre-implementation stage, not a numbered implementation phase.

Approval of this document authorizes the bounded scope. By BL-046 (2026-12-26), the Project Owner has explicitly lifted the implementation hold and authorized Phase 1 Core Prototype implementation to begin incrementally.

Implementation must remain within this document's approved scope and exclusions. Character and visual assets may use temporary placeholders for the first functional trial. This authorization does not approve production integrations, paid services, deployment, or any pending production policy.

## Security and cost constraints

- Never place API keys, tokens, passwords, or other credentials in the repository, game project, or Android APK.
- Do not request or use paid API services for the local prototype.
- Keep AI/TTS and external connector behavior simulated locally.

## Governance

Any scope expansion, production integration, paid service usage, final renderer selection, or new operational policy requires a separate explicit Project Owner decision and must be recorded in DECISION_LOG.md.
