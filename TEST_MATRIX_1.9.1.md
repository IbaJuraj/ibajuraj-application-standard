# IbaJuraj Application Standard 1.9.1 — PATCH test matrix (DRAFT)

**Source baseline:** published tag `standard-v1.9.0`, SHA `9346190c3096f1ac272ff9fc03621419048e0f4d`. Source fix from review-only PR #17 SHA `7f9df189632c2c34b8a6cd939e8823385e77c1f9`.

| Test / gate | Expected result | State before exact-head CI |
|---|---|---|
| Current release version, catalog, schema, template and document references | All refer consistently to 1.9.1 | PENDING |
| Catalog object-by-object comparison to 1.9.0 | 138/138 rule objects exactly identical | PENDING |
| Published 1.9.0 tag unchanged | Tag still points to original 1.9.0 commit | PENDING independent GitHub verification |
| Complete SHA-256 inventory and no unlisted files | PASS, exact manifest coverage | PENDING |
| Existing validator regression suite + 2 patch tests | 49/49 PASS | PENDING |
| Nested sourceRevision mismatch | Validator FAIL, not PASS | PENDING |
| Legacy report missing optional nested sourceRevision | No new failure | PENDING |
| Conflicting top-level sourceRevision | Validator FAIL | PENDING |
| Invalid/unknown artifact, fake hash and missing runtime execution | FAIL or PENDING as already specified | PENDING |
| Authentic exact-build app report/positive evidence, independently reviewed | Genuine origin and correct app/source/phase | PENDING |
| New branch/PR CI + separate owner release authorization | Exact commit CI PASS and explicit permission | PENDING |
| Post-merge CI and future annotated release/tag | PASS only after separate authorization | NOT AUTHORIZED |

**Important:** Synthetic fixture passes are not physical-device tests. A 1.9.1 CI success is not individual app conformance PASS.
