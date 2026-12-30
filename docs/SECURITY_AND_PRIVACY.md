# Security and privacy baseline

Use least privilege, purpose limitation, data minimization, and explicit authorization. Enforce workspace/participant isolation with server-side authorization and tested RLS. Keep original documents in private storage with short-lived access grants. Separate provenance, verification, freshness, sensitivity, and permission. A fact reusable internally is not automatically approved for external disclosure.

Never commit secrets, service-role keys, tokens, participant records, family information, uploaded documents, production dumps, or logs containing personal data. Use synthetic fixtures. Do not treat UI hiding as a security boundary.

Sensitive profile facts, document ingestion, application automation, and external disclosure should use server-side Edge Functions and private Storage. Do not expand plaintext browser CRUD for sensitive participant context.

Current builds are staging/proof-of-concept baselines and are not represented as HIPAA compliant or production hardened. Architecture documents are design direction, not proof controls are deployed. Complete security review and verification before sensitive use or compliance claims.
