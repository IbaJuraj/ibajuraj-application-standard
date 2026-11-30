# IbaJuraj Application Standard 1.9.1 — PATCH promotion checklist

**DRAFT / NOT AUTHORIZED FOR MERGE OR PUBLICATION — 30 Nov 2026.**

- [x] Scope defined: minimum validator fix, no new normative requirements; preserving existing 138 rule objects.
- [x] PR #17 reviewed separately; two new synthetic tests established.
- [ ] Independent actual 1.9.1 metadata, schema, 141+ file integrity, conformance template, release docs consistency readback.
- [ ] Exact 1.9.1 branch HEAD CI PASS with all 49 unit tests and a complete manifest.
- [ ] Explicit comparison all 138 `rules[]` objects unchanged from published 1.9.0; signed source/provenance review.
- [ ] Authentic exact-build positive app execution report evidence or safely redacted equivalent with origin trace, compatibility, negative cases.
- [ ] GitHub PR exact-head diff and governance/ADR final risk review (central vs per-app distinction preserved).
- [ ] Separate owner authorization to merge into main; no force pushes, no release bypass.
- [ ] Post-merge CI and precise main commit identity checked.
- [ ] **Separate authorization** for annotated new tag `standard-v1.9.1` and GitHub Release publication (no overwrite of 1.9.0).
- [ ] Library Master handoff and roadmap updated only upon documented state transition.

**Do not claim stable 1.9.1 just because branch-local `standard.json` says `active`.** That metadata is the prepared future post-approval payload; the public authority remains 1.9.0.
