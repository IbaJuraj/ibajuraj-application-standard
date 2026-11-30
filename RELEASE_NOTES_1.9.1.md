# IbaJuraj Application Standard 1.9.1 — PATCH release notes (DRAFT)

**Prepared:** 30 November 2026. **Status: REVIEW CANDIDATE / NOT PUBLISHED.** Proposed new tag: `standard-v1.9.1`; latest published stable: `standard-v1.9.0`.

## Scope

- Correct `Checks/evidence_contract.py`: when `report.app.sourceRevision` exists, validate it against `STANDARD_CONFORMANCE.json → app.sourceRevision`. The existing top-level `report.sourceRevision` check remains.
- Preserve compatibility with historical reports that do not contain the optional nested field.
- Add two negative/positive compatibility unit regression cases (suite total expected **49**).
- Synchronize `STANDARD_VERSION`, `standard.json`, `CONFORMANCE_CATALOG.json` metadata, manifest/template schema, release documents, source comments, and full `SHA256SUMS.txt` with the proposed 1.9.1 payload.
- **No modification to any of the 138 `rules[]` objects**, existing ID, obligation, scope, evidence type or release-blocking semantics. No new communication or consolidation rules in this PATCH.

## Scope boundaries and evidence

Central Standard release != certification of any app. A self-declared PASS or test name does not prove executed UI/runtime; retain exact source, app version/build, phase, runner, primary artifact SHA and genuine evidence provenance. Existing apps remain on previously adopted Standard until explicitly upgraded.

## Publication gate

Final exact-HEAD CI, authentic app report/positive evidence as required by the release plan, explicit owner approval, merge, post-merge CI, verification of the newly created immutable annotated `standard-v1.9.1` tag and public release. **None of these publication actions are authorized by preparing this document.**
