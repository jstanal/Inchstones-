# Source package inventory and transfer safety

## Packages inspected

The Library archive `Inchstones_Build_1.4.1_Syntax_Fix.zip` contains the most recent small first-pilot package inspected in this pass:
- `app.js` (53.5 KB)
- `index.html` (31.0 KB)
- `supabase-client.js`
- `boot-diagnostics.js`
- `config.js`
- `015_collaboration_and_repair_lifecycle.sql`
- `016_outcome_milestone_events.sql`
- `_headers`, `robots.txt`, and brand assets

The package README identifies this as a staging-only pilot. It reports migrations 015 and 016 as already applied to staging. They must not be rerun without checking migration history.

The archive `Inchstones_Latest_Diagnostic_Build.zip` is an older diagnostic build. Its config points to a different Supabase project and its source includes participant-specific legacy context. It is not a safe portable source package and must not be copied into this public repository.

The `Inchstones_Recovery_Candidate_v5.zip` archive includes a JSON starter dataset with participant information. That dataset is excluded from GitHub. Do not publish it, even as a fixture.

## Configuration handling

The pilot archive's `config.js` contains a staging Supabase URL and publishable key. Although a publishable key is designed for browser use and is not a service-role secret, the project-specific values should not be embedded in the portable repository. Use `pilot/config.example.js` and provide real staging values only in a local, ignored `config.js`.

## Transfer status

- Product and architecture documentation is committed under `docs/`.
- Pilot README and a sanitized config template are committed under `pilot/`.
- The complete pilot application source, migrations and binary brand assets have been identified locally but are **not yet committed**. Do not treat this repository as a complete build or deploy from it yet.
- No Supabase or Netlify configuration was changed.
- No participant dataset was committed.

## Next transfer steps

1. Transfer the exact 1.4.1 application files and original migration contents without altering behavior.
2. Add brand assets and deployment headers.
3. Run static syntax checks and compare the transferred files against the archive.
4. Add a CI check for JavaScript syntax and accidental secret/participant-data inclusion.
5. Only then label the repository as a reproducible pilot source snapshot.
