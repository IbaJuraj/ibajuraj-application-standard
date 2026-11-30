# IbaJuraj Application Standard 1.9.0 — Stable promotion checklist

**Prepared for review; not authorization to merge or create tag.** C-04 and C-05 are central evidence gates, not blanket app release PASS.

- [x] C-01 119 inherited stable IDs preserved; 138 unique 1.9.0 rules and freeze (no 139th communications rule).
- [x] C-03 negative/PENDING guard pilot; unexecuted evidence remains PENDING, wrong/forged evidence FAIL.
- [x] C-04 real Calculator R10 native+ROOT UI positive evidence accepted in RC4 pilot; raw artifacts and validator log archived privately, not published in GitHub.
- [x] C-05 five-app cross-source register complete with pending and source conflicts intact.
- [x] C-06 IJAS-0041 governance/central vs per-app separation documented.
- [ ] C-02/C-07 fresh exact **promotion-commit** GitHub CI (138 rules, 47 tests, complete SHA manifest) — verify after PR push.
- [ ] C-07 final release diff/risks/release notes checked on the exact new head and absence of unintended modifications.
- [ ] C-07 separate explicit owner authorization for merge of release PR and creation of `standard-v1.9.0` tag.
- [ ] Post-merge main CI and stable tag/release verification.

Unresolved app issues remain outside this central publication: Calculator full 95-rule/7-family RC gate, Voice2 minus, Swift6 warnings; independent release evidence for TradeBook, Strážca, Peňaženka and Lex Drive; no N/A without verified source. No iOS build, App Store Connect operation, Cloudflare or Telegram change.
