# AI interface requirements

The AI interface is a primary platform access layer. It must not be a disconnected chatbot or maintain a separate copy of the truth.

## Shared service layer
The visual UI, conversational interface, and proactive agents use the same authenticated domain services. The canonical database is authoritative. AI must not bypass validation, authorization, relationship integrity, or audit requirements.

## Capabilities
- Understand user intent and authorized participant/workspace context.
- Retrieve and explain current records, relationships, status, evidence, and uncertainty.
- Research resources and funding while preserving source, date, evidence, confidence, and duplicate status.
- Plan sequenced actions, dependencies, owners, deadlines, and effort.
- Create/update supported records through typed tools and services.
- Monitor deadlines, blockers, changes, opportunities, and missing information.
- Communicate proactively when useful and remain available on demand.

## Approval and audit
Enforce authorization server-side for every read and write. Classify action risk and reversibility. Require contextual explicit approval for external disclosure, attestations, submissions, purchases, and irreversible actions. Record actor, scope, purpose, recipient, approval, revocation, source, and outcome. Do not claim completion before the underlying service confirms it.

## Technical foundations
Typed/versioned domain APIs or Edge Functions; server-side authorization; tool registry with schemas and risk classes; idempotency; audit events; job queue/scheduler; evidence/provenance model; human approval service; and observability.

The current pilot does not yet implement persistent Ask Inchstones, cross-platform agent tools, or proactive monitoring. This document describes target requirements, not current functionality.
