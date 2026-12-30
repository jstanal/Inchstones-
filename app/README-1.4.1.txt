INCHSTONES — FIRST PILOT BUILD 1.4

Purpose
A simplified three-destination experience: Home, Journey and Team. The underlying staging schema remains relational; the caregiver-facing experience is organized around the full solution journey rather than database categories.

What changed in 1.4
- Added startup diagnostics so module-load, script-load and uncaught runtime errors appear on the login screen.
- Prevents silent login-form submission when the sign-in module has not initialized.

What changed in 1.3
- Replaced six primary tabs (Today, Needs, Solutions, Care, Team, More) with Home, Journey and Team.
- Consolidated needs/outcomes, solutions/components, communication continuity, funding, procurement, repair/service and outcome evidence under Journey.
- Moved workspace and participant switching into a collapsed settings row so it no longer dominates the top of the screen.
- Removed the six-stage process diagram; it described the system instead of telling the caregiver what to do.
- Reframed Journey around priorities, outcomes and contextual next steps.
- Removed adjacent global “Add outcome” and “Add Inchstone” controls. Outcomes are now created from a priority; Inchstones are created only within the outcome they support.
- Added plain-language definitions: an outcome is the meaningful change desired in everyday life; an Inchstone is a concrete step or evidence of progress toward that outcome.
- Expanded the communication continuity starter structure with outcome milestones covering primary repair/replacement, backup evaluation, acquisition/configuration and real-world testing.
- Starter setup creates structure only. It does not invent device facts, provider details, dates, funding, communications or progress.

Data and first use
The Supabase migrations create tables, relationships and security policies; they do not populate participant records. This package does not automatically import records from an older application or another Supabase project.
1. Deploy this package to the separate staging Netlify site, not the production site.
2. Sign in with the existing staging account.
3. If the workspace has no participant, create the participant space first.
4. Open Journey and choose “Set up communication continuity.” This creates a reusable structure for the first pilot and reuses exact-title records where present. It is a framework, not imported participant data.
5. Add only information that is known. Unknown provider names, dates, repair references, costs, funding, communications and progress remain blank until confirmed.

IMPORTANT — real data is not yet migrated. The older Diagnostics4 build is configured to a different Supabase project (wrhwjnzaqyfxygfgvuev), while this pilot uses the staging project (ggcqwxmeyjedjcweolac). They are separate databases. The older build loads legacy tables such as needs, challenges, desired_outcomes, solutions, components, resources, funding_paths, procurement_steps and action_items. A controlled export, field mapping, relationship reconciliation and import are required. This build does not claim that legacy data has been imported. Do not create duplicate participant records or assume the two projects share data.

Database
- This build uses the existing staging Supabase project and publishable key in config.js.
- The user has already confirmed migrations 015 and 016 succeeded in staging. Do not rerun them.
- No new SQL migration is required for this UI/navigation revision.
- Never put a Supabase secret or service_role key in config.js.
- Production application and production database must remain untouched.

First pilot scope
The communication continuity pilot must cover the complete solution journey:
1. Understand the desired outcome and current gap.
2. Explore possible solutions and alternatives.
3. Identify required components, services, dependencies and practical requirements.
4. Research funding, obtain quotes, apply for/confirm funding, procure or arrange repair/replacement.
5. Deliver, configure, implement, train and maintain the solution.
6. Gather dated evidence of actual communication access and use; distinguish administrative completion from improvement in the desired outcome.

The pilot has three connected workstreams:
- Primary device repair, return, testing or replacement.
- Backup communication options: requirements, evaluation, funding, acquisition, configuration and usability confirmation.
- Team coordination: people, communications, commitments, ownership, follow-up and closure.

Limitations
- External collaborator invitations, direct collaborator sign-in/contributions and email sending are not implemented.
- Automated document ingestion, application extraction, web discovery, calendar integration and persistent Ask Inchstones are not implemented.
- Funding leads are not awards. Potential funding must never be presented as approved.
- Outcome milestones are not automatically achieved. Component, procurement or administrative completion is not proof of improved outcomes.
- Do not store detailed medical records, government identifiers, insurance member IDs, passwords or other highly sensitive information in this proof of concept.

Deployment
Deploy the contents of this folder to a new/separate Netlify site. Do not overwrite the existing working site. Keep the current production and diagnostic builds intact.
