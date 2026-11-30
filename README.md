# IbaJuraj Application Standard 1.9.0

**Stable-promotion review.** This isolated branch prepares the stable 1.9.0 package. Public `main` and tag `standard-v1.8.0` remain unchanged until the owner separately approves merging and creating `standard-v1.9.0`.

## Scope

The machine-readable catalog has **138 unique `STD-*` rules**: 119 inherited from stable 1.8.0 plus 2 RC1, 10 RC2, 3 RC3, and 4 RC4 compatible additions. No rule object is removed or silently waived. Scope is frozen at 138; proposed `STD-RELEASE-COMMS-001` is intentionally deferred to the next minor version. The two proposal identities remain distinct: `IJAS-0034` (release communications) and `IJAS-0042` (async invite responsiveness).

New contracts: `STD-BACKUP-001` portable backup scope and integrity; `STD-BACKUP-002` safe restore/rollback; `STD-SHARE-001` durable recipient-shared content parity; `STD-UPDATE-001` accurate non-blocking update notices. Existing security, data, UI, AI governance and release-quality checks remain applicable per capability and phase.

## Validation

```bash
bash Checks/validate-standard.sh
python3 -m unittest Checks/test_validate_app_conformance.py
python3 Checks/validate-app-conformance.py --standard-root . --app-root /path/to/app --phase release-candidate
```

A declaration or test name alone is not evidence. `unit`/`ui`/`runtime` results require genuine executed artifacts, matching exact source/build identity, runner and timestamps, and SHA256 verification. Missing release evidence remains `PENDING` rather than `PASS`.

## Governance

Central C-04 positive pilot uses Calculator 1.15.0 Build64 R10 (62/62 native tests, one successful ROOT UI family) and passed the validator's positive checks within an overall `PENDING/exit2`. C-05 central capability register is complete, but unproven per-app capabilities and full release acceptances remain pending. See `C04_CENTRAL_PILOT_2026-11-30.md` and `Proposals/IJAS-0041-central-standard-promotion-vs-app-release-adr.md`.

No new iOS binary, Cloudflare worker, Telegram bot, App Store deployment or application-standard adoption occurs by changing this repository. The new stable tag requires a separate owner decision after fresh exact-head CI and risk review.

Relevant source docs: [Normative Standard](IBAJURAJ_APPLICATION_STANDARD.md), [Execution evidence](EXECUTION_EVIDENCE_CONTRACT.md), [Migration](MIGRATION_1.9.0.md), [Checklist](RELEASE_CHECKLIST_1.9.0.md), [Release notes](RELEASE_NOTES_1.9.0.md).
