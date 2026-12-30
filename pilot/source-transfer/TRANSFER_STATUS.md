# Source transfer status

The 1.4.1 archive was extracted and inspected locally. It contains the actual browser application, client wrapper, startup diagnostics, two SQL migrations, HTML shell, headers and two PNG brand assets.

The archive's `config.js` contains staging project configuration. It is intentionally excluded from the repository. Use the sanitized `pilot/config.example.js` and a local ignored config file instead.

The source files are not yet committed. The transfer mechanism available in this session accepts text or base64 content but does not expose a direct local-file-to-GitHub upload. Compressed source snapshots are being staged as GitHub blobs to avoid manually rewriting source code. No source file should be considered transferred until its decompressed contents are verified against the archive.
