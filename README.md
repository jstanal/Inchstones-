# Inchstones

A practical platform for turning complex support needs into coordinated action and meaningful outcomes.

> We all have a mountain to climb. Let’s climb it together.

This repository is intended to be the portable, AI-readable source of truth for Inchstones: product vision, requirements, architecture, source code, deployment guidance, and development decisions. It should work across AI development tools and not depend on one assistant or chat history.

## Product principle: AI is a primary interface

AI access is a foundational requirement, not an optional chatbot. The application organizes information and workflows; an AI interface makes the platform accessible through natural conversation. It should understand, retrieve, explain, research, coordinate, and—within explicit permissions—create or update records across the platform. It should identify gaps, uncertainty, conflicts, deadlines, and useful next steps. It must seek human approval before consequential actions or external disclosure.

The AI interface must operate over the same canonical data, relationships, permissions, and workflow services as the visual application—not a disconnected conversational copy.

## Source baseline and repository layout

- `app/` — active First Pilot Build 1.4.1 source (December 28, 2026).
- `archive/v6-contextual-management/` — preserved earlier application baseline, not the active app.
- `docs/` — product, UX, architecture, data, security, and implementation-status documentation.
- `supabase/migrations/` — SQL migrations included with the current pilot.
- `decisions/` — recorded product and architecture decisions.
- `AGENTS.md` — instructions for AI coding agents.

The 1.4.1 package is a staging pilot, not proof of the live production deployment. Production Netlify and Supabase must remain untouched until a separately approved deployment and verification plan is completed.

## Important implementation status

The current pilot includes a three-destination Home / Journey / Team experience and staging-oriented Supabase integration. It does **not** yet implement the full persistent Ask Inchstones agent, proactive background alerting, external discovery, application/document automation, collaborator invitations, or the complete secure participant-context architecture. See `docs/PRODUCT_REQUIREMENTS.md`, `docs/AI_INTERFACE_REQUIREMENTS.md`, and `docs/IMPLEMENTATION_STATUS.md`.

## Local setup

1. Deploy the contents of `app/` only to a **separate staging** Netlify site.
2. Copy `app/config.example.js` to `app/config.js` and set the staging Supabase URL and publishable key.
3. Never put a Supabase secret or `service_role` key in browser code.
4. Use a staging project and test account. Do not point this baseline at production.
5. Do not rerun migrations 015 or 016: the release notes report they have already been applied to staging. Verify migration history before any database operation.

The committed `app/config.js` is intentionally a placeholder. Configure real values locally or through deployment configuration; do not commit credentials.

## Data and privacy

No participant starter-data export, family records, credentials, or production database dump belongs in this repository. Keep participant data out of Git. Use synthetic fixtures for tests. Original documents should be held in private storage with purpose-bound access; a fact collected for internal coordination is not automatically approved for external disclosure.

## Development guardrails

- Preserve working behavior and inspect the current source before changing it.
- Do not deploy to or modify production without explicit authorization.
- Do not apply database migrations without verifying the target project, current schema, and migration history.
- Distinguish verified facts, reported information, AI inferences, and unknowns.
- Distinguish candidate funding/relationship matches from confirmed eligibility or coverage.
- Do not treat administrative completion as evidence of participant outcome progress.
- Require human approval for attestations, external disclosure, submissions, purchases, and other consequential actions.
- Update documentation and tests alongside code changes.

See `AGENTS.md` for AI agent instructions.
