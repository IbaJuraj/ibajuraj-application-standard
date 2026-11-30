# IbaJuraj Application Standard 1.9.0 — Stable release notes

**Prepared:** 30 November 2026. **Tag target:** `standard-v1.9.0` (create only after exact-head CI and separate owner approval). **Previous stable:** `standard-v1.8.0`.

## Scope and compatibility

- 138 unique machine-readable rules; the 119 IDs published in 1.8.0 are retained.
- RC1: 2 compatible rules on remote UI responsiveness and verifiable functional sources.
- RC2: 10 rules refining full release-quality gates and AI-assisted audit (not an AI-only release approval).
- RC3: 3 rules on provider/fallback safety and controlled AI adaptation.
- RC4: `STD-BACKUP-001` complete portable backup/integrity; `STD-BACKUP-002` safe staged restore, actual second-device proof and rollback; `STD-SHARE-001` durable recipient content parity/edit/revoke; `STD-UPDATE-001` distribution-correct, localized non-blocking notices.
- Existing applicable MUST/MUST NOT remain binding at each app's release-candidate gate. Ordinary development does not require full whole-app RC audit; `post-release` uses its own monitoring phase.
- Actual unit/UI/runtime execution evidence requires exact app/source/build identifiers, time/runner, device/OS where applicable, and a SHA-256-verified primary artifact. A self-asserted PASS remains insufficient.

## Governance / deferred scope

- Central Standard publication is distinct from full application certification (`IJAS-0041`). Cross-app C-05 documentation register is complete, not an attestation of all five apps.
- Native and ROOT UI positive evidence from Calculator 1.15.0 Build64 R10 was accepted by the RC4 validator in a scoped central pilot; its 93 other rule checks and six screen families are still PENDING. The spoken minus issue and Swift6 warnings remain application backlog.
- `IJAS-0034` release communication proposal and `STD-RELEASE-COMMS-001` normative adoption are deferred to the next minor (not a 139th rule here). `IJAS-0042` is reserved for async invite behavior while preserving `STD-ASYNC-002`.
- No silent migration or auto-opt-in of apps, user databases, cloud identities, security credentials, TestFlight or App Store builds.

**Publication requirement:** do not merge/tag unless this promotion commit has new green package/manifest/validator tests, final risk review and explicit independent owner approval.
