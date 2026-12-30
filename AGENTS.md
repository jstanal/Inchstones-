# AI development agent instructions

Read README.md and docs/ before changing code. Treat this repository as the portable source of truth.

- Inspect the existing app, schema assumptions, and tests before editing.
- Preserve the working foundation; do not replace the application wholesale.
- Never modify production Netlify or production Supabase without explicit approval.
- Never run migrations without verifying the target project and migration history. Migrations 015 and 016 are reported as already applied in staging.
- Never commit secrets, service-role keys, participant records, private documents, or real family data. Use synthetic fixtures.
- Enforce authorization server-side; UI hiding is not security.
- Separate provenance, verification, freshness, sensitivity, and permission for participant facts.
- Treat AI-generated funding and relationship matches as proposals until reviewed.
- Require explicit approval for external disclosure, attestations, submissions, purchases, and other consequential actions.
- Update tests and documentation with material changes; report exactly what was tested.
