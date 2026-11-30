# Standard 1.9.0 — Stable validation matrix

This matrix covers the **central Standard package**. Per-application RC gates remain independent.

| Check | Expected result / scope |
|---|---|
| `bash Checks/validate-standard.sh` | metadata/catalog/version/tag integrity; all 138 IDs; complete SHA manifest |
| `python3 -m unittest Checks/test_validate_app_conformance.py` | 47 regression scenarios, including FAIL/PENDING and negative fixtures |
| `Checks/validate-app-conformance.py --phase release-candidate` | explicit real app version/build/source and source-backed capabilities |
| C-04 actual native/UI pilot | Calculator R10, 62/62 Xcode Success and one ROOT UI accepted; full Calculator release still PENDING |
| C-05 capability status | 45/45 historic register items, 29 scope PENDING, 14 source-present, 2 conflicts; not app-certification |
| Exact HEAD GitHub Actions CI | must be green on *new promotion commit*, not only old RC4 head |
| SHA256SUMS | covers all tracked files excluding itself/caches; exact content SHA-256 |
| C-07 | final diff/risks, governance sign-off and separate explicit owner approval before merge/tag |

Historical candidate test matrix: `TEST_MATRIX_1.9.0_RC4.md`. All six remaining Calculator screen-family checks and 93 other app-level MUST remain explicitly pending.
