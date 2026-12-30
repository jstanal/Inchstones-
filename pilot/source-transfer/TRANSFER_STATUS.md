# Source transfer status

## 1.4.1 source package

The sanitized 1.4.1 source archive was extracted and inspected locally. The following original files have been committed to this repository:

- `app/supabase-client.js`
- `app/boot-diagnostics.js`
- `app/README-1.4.1.txt`
- `app/_headers`
- `app/robots.txt`
- `supabase/migrations/016_outcome_milestone_events.sql`

The core application files `app.js` and `index.html`, migration `015_collaboration_and_repair_lifecycle.sql`, and the two PNG brand assets are **not yet committed**. The repository is therefore not yet a complete deployable copy of the 1.4.1 package.

## Configuration

The original staging configuration is retained separately in the user's private ChatGPT Library at `/Inchstones/Private/Staging/config.js`. It is not part of this public repository. The repository's `pilot/config.example.js` is a placeholder template; copy it to a local `config.js` and supply the appropriate staging project URL and publishable key.

The staging URL and publishable key are not service-role credentials. The key is intended for browser use, but the actual values are kept out of the public repository to keep environment configuration separate and reduce accidental exposure. Never put a Supabase secret/service_role key in browser code or GitHub.

## Transfer limitation

The connected GitHub actions currently available in this session support UTF-8 text and base64 blob content, but do not expose a direct local-file/binary upload operation. The remaining files require a reliable binary/text transfer route; do not reconstruct or silently substitute the original application source.

No deployment or Supabase changes have been made.
