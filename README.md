# IbaJuraj Application Standard 1.9.1 — PATCH promotion candidate

**Not published / review only.** The most recent publicly published stable Standard is [1.9.0](https://github.com/IbaJuraj/ibajuraj-application-standard/releases/tag/standard-v1.9.0). This branch prepares an **atomic candidate package for future 1.9.1 publication**. Its `active` metadata represents the proposed post-approval release payload *on this review branch only*. No merge, tag or GitHub Release is authorized by this file.

## Scope

- Base: published 1.9.0 (`9346190c3096f1ac272ff9fc03621419048e0f4d`); carries the exact PR #17 source-revision consistency fix.
- **138 `STD-*` rule objects preserved exactly** (119 inherited from 1.8.0 and 19 incorporated in 1.9.0). No new normative rule, applicability change, exception or per-app certification.
- Optional `executionReport.app.sourceRevision` must equal the manifest source revision when present; legacy reports without it remain supported. The top-level sourceRevision check stays mandatory.
- Release docs, schema, template, version metadata and complete SHA-256 inventory are synchronized for 1.9.1. No changes to app binaries, user data, Cloudflare, Telegram or App Store.

## Validation

```bash
bash Checks/validate-standard.sh
python3 -m unittest Checks/test_validate_app_conformance.py
python3 Checks/validate-app-conformance.py --standard-root . --app-root /path/to/app --phase release-candidate
```

Validator PASS confirms report consistency and recorded artifacts, **not** independent physical execution authenticity. A separate exact-build real-app acceptance remains a promotion gate.

## Governance

The existing [Governance](GOVERNANCE.md) applies. This candidate requires exact-HEAD CI, manifest review, real app provenance/positive evidence where specified, independent owner authorization for merge, and a separate post-merge review and approval before creating the *new* annotated tag `standard-v1.9.1`. The previous `standard-v1.9.0` tag must never be moved.

Release material: [Standard](IBAJURAJ_APPLICATION_STANDARD.md), [Evidence](EXECUTION_EVIDENCE_CONTRACT.md), [Migration](MIGRATION_1.9.1.md), [Checklist](RELEASE_CHECKLIST_1.9.1.md), [Test matrix](TEST_MATRIX_1.9.1.md), [Release notes](RELEASE_NOTES_1.9.1.md). The 1.9.0 files remain available as historical, unchanged records.
