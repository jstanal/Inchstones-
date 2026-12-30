# First Pilot Build 1.4.1

This is the source package for the Inchstones first pilot. The caregiver-facing experience has three destinations: Home, Journey and Team. The underlying data model remains relational.

## Included
- Browser application source and static assets
- Supabase browser client (publishable key only)
- Startup diagnostics
- Staging migrations 015 and 016

## Configuration
Copy `config.example.js` to `config.js` and enter the URL and publishable key for a dedicated staging Supabase project. Never use a secret or service_role key in browser code. Never commit real participant data or production credentials.

## Deployment safety
Deploy only to a separate staging site. Do not overwrite production. Migrations 015 and 016 were previously reported as applied to the staging project; verify migration history before applying anything. Do not rerun them.

## Known limitations
Persistent Ask Inchstones, proactive monitoring, external collaborator access, document ingestion, funding discovery, calendar integration and email sending are not implemented in this pilot.
