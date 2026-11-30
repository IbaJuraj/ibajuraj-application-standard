# Migration from IbaJuraj Standard 1.8.0 to stable 1.9.0

The Standard metadata and catalog are upgraded to active 1.9.0 only when the release PR is merged and tag `standard-v1.9.0` is approved. **This is not an automatic repin of existing application builds.** The 119 stable 1.8.0 IDs are preserved; 19 additional capability/phase-scoped contracts produce 138 rules total.

1. For each app, choose a real nominated version/build and establish a verifiable 40-hex commit or reproducible 64-hex source-tree identity.
2. Set `standardVersion: "1.9.0"`, `standardCandidate: null`, and update the app's pin/manifest with source-backed capability flags. Don't fabricate `false`/N/A for unreviewed features.
3. Use `--phase development` for iterative reports, `--phase release-candidate` for release blocking conformance, and `--phase post-release` for supported monitoring.
4. Provide authentic unit/UI/runtime results, exact check IDs, timestamp, runner, device/OS where needed, local artifact files and SHA-256. Missing evidence stays PENDING; mismatched or tampered evidence fails.
5. Revalidate persistent data, local upgrade continuity, independent restore, true recipient content parity, backend production truth, language/accessibility and provider update notices **only when actually supported and applicable**.
6. Use each app's own final candidate release gate and risk/exception record. Central Standard publishing never certifies or unlocks an app's release by itself.
7. No app source, build number, persistent data, cloud token, report bot or App Store distribution is altered by this migration document.

The historical RC4 migration and 1.9.x proposals remain in `MIGRATION_1.9.0_RC4.md` and `Proposals/` for traceability. Current details: `IBAJURAJ_APPLICATION_STANDARD.md`, `EXECUTION_EVIDENCE_CONTRACT.md`, `TEST_MATRIX_1.9.0.md`.
