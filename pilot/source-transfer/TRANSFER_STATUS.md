# Source transfer status

The 1.4.1 archive was extracted and inspected locally. The sanitized source package is prepared, but the application source files have **not yet been committed** to this repository.

The original staging configuration is retained separately in the user's private ChatGPT Library at `/Inchstones/Private/Staging/config.js`. It is not part of this public repository. The repository's `pilot/config.example.js` is a placeholder template; copy it to a local `config.js` and supply the appropriate staging project URL and publishable key.

The staging URL and publishable key are not service-role credentials. The key is intended for browser use, but the actual values are kept out of the public repository to keep environment configuration separate and reduce accidental exposure. Never put a Supabase secret/service_role key in browser code or GitHub.

No application source file should be considered transferred until it has been committed and verified against the sanitized archive.
