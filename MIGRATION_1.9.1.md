# IbaJuraj Application Standard 1.9.1 — Migration (PATCH DRAFT)

**Candidate only; public stable remains 1.9.0.**

- 1.9.1 does not introduce a new normative rule or change any existing applicability, so it requires no user-data migration and no automatic app rebuild.
- The evidence validator now rejects a report that *supplies* contradictory nested `app.sourceRevision`. Report generators should either set the nested field to the **exact** manifest source revision or omit it if using the legacy layout. The top-level revision remains required and checked.
- New conformance manifests pin `standardVersion: "1.9.1"` only after explicit adoption, with exact app version/build/source revision and real executed evidence. Existing 1.9.0 manifests remain valid when used with the published 1.9.0 Standard.
- For apps already using nested revision metadata: verify their real (redacted) report against the patch validator before migration. A failing mismatch indicates a report integrity problem to diagnose, not an automatic excuse to drop the identity check.
- Before promotion: test strict fail-closed behavior and legacy compatibility against authentic exact-build inputs, complete app-specific release gates remain independent.
