# Changelog

## 1.9.1 — PATCH candidate, 2026-11-30 (NOT PUBLISHED)
- Fix optional nested execution-report `app.sourceRevision` mismatch detection; retain support for legacy reports omitting the nested field (PR #17 source patch).
- Consolidate proposed release metadata, schema, templates, documentation and complete file hashes for 1.9.1 review.
- No changes to all 138 catalog rule objects; no new MUST, no per-app adoption, no modifications of published 1.9.0 tag.
- Release promotion requires an independent owner decision; candidate CI PASS is not permission to merge/tag.

## 1.9.0 — stable promotion preparation, 2026-11-30
- Prepared promotion of 138 normatively unchanged RC4 rule records to active 1.9.0 metadata, schema, release notes and complete integrity manifest.
- Central C-04 native+ROOT UI pilot accepted with authentic primary evidence; incomplete app acceptance remains PENDING.
- C-05 applicability register and IJAS-0041 separation preserved. `STD-RELEASE-COMMS-001` remains deferred.
- Actual publication requires new exact-head CI and separate explicit owner merge/tag approval; the existing public 1.8.0 stays current until then.


## 1.9.0 RC4 – 2026-10-16 (candidate)

### Main synchronization and scope freeze — 29 November 2026

- Incorporated approved main PR #14 as a **proposal**, not as an additional RC4 rule: `IJAS-0034` release communications (`STD-RELEASE-COMMS-001`) is deferred to next minor after 1.9.0.
- Renamed conflicting historical async proposal `IJAS-0034` to `IJAS-0042`; kept its existing normative `STD-ASYNC-002` unchanged.
- Candidate catalog remains **138**; no application build, stable branch, release tag or production system changed.


### RC4 consolidation — 2026-10-16 (prior to app adoption)

- **No rule IDs removed**, stable authority 1.8.0 unchanged, candidate count 138.
- 90 inherited rules gained descriptive, non-normative human-readable titles.
- Scoped seven Release Candidate gate rules to `release-candidate`, and `STD-POSTRELEASE-001` to `post-release`.
- External developer/CI equivalent is acceptable under `STD-DIAG-001`, without a production diagnostic UI.
- `STD-LOC-005` requires an actual own language selector, `STD-SHARE-001` persistent shared content.
- `STD-AUTH-SOURCE-001` distinguishes offline norm/legal citations from live sourced data freshness/staleness.
- Template corrected for previously missing `hasAuthoritativeFunctionalSources` and `hasRemoteInviteShareAccessFlow` and new feature flags.
- Executed evidence contract separates real PASS from declared `test`/Markdown path; exact build/source/phase, runner/date and artifact hash verified. Missing = PENDING; mismatched/failed = FAIL.
- Phase and evidence negative regression tests added. No app code, database, CloudKit container or user backup changed.


### Added
- Four capability-scoped cross-app rules: `STD-BACKUP-001/002`, `STD-SHARE-001` and `STD-UPDATE-001`; RC3 134 → RC4 **138 candidate rules**.
- Portable backup scope, completeness, authenticated integrity/encryption and independent recovery material.
- Restore preflight, checkpoint/rollback, fault injection and isolated-device full-state verification.
- Two-account shared-content parity after invite and later edit/revoke, preventing empty first-sync overwrite.
- App update notice policy: source/channel/storefront correctness, distinct successful-check time and retry, per-version snooze and non-blocking UI.
- Strict Boolean capability switches and deterministic conformance regression coverage.

### Preserved
- Published 1.8.0 stable authority and 119 stable rules.
- All original 134 RC3 rules and meanings, AI/Release Inspector governance and existing iPad/adaptive contracts.
- No change to any app build, production data, CloudKit container or encryption key.

### Pending
- Exact-commit candidate CI and checksum manifest verification; cross-app runtime gates before any promotion. These requirements are not declared PASS just because code exists.


## 1.9.0 RC3 – 2026-09-25

### Added
- `STD-AI-005` — provider/runtime, on-device/cloud transparency and graceful fallback.
- `STD-AI-006` — untrusted input/output boundary, structured-output validation, AI eval/regression and rollback.
- `STD-AI-007` — controlled adaptation/self-learning, separate learning memory, provenance, reversibility and human reset.
- Machine-readable `ai.features[]` metadata with stable feature ID, risk profile and execution mode.
- AI capability flags for on-device, cloud, tools, adaptive behavior and personalization.
- Candidate catalog expanded from 131 to **134 unique rules**.

### Consolidated
- `STD-AI-001` and `STD-AI-002` retain their stable identities and are explicitly defined as grounded/verified assistance and user transparency/fallback/feedback contracts.
- `STD-AI-003` is generalized from Release-Inspector-only wording to advisory, explainable and read-only-by-default AI.
- `STD-AI-004` is generalized to privacy, data minimization, sanitization and secure secret handling for all AI use.
- AI release review remains subordinate to deterministic Release Inspector PASS/FAIL.

### Reference implementation
- Apple Foundation Models / Core AI are documented as reference on-device implementations, not mandatory technologies.
- TradeBook is the first intended RC3 pilot for local/cloud AI review and controlled adaptation contracts.

### Pilot clarifications
- Distinguishes model/device support, runtime readiness and successful execution.
- Allows a deterministic non-generative fallback while requiring it to be identified separately from model AI.
- Adds machine-readable `runtimeKind` and `fallbackKind` metadata without adding a new rule ID.
- Clarifies controlled-learning lifecycle: candidate → confirmed → active/usable → revoked/reset.
- Requires freshness/provenance for time-sensitive news, price, on-chain and event inputs.
- Clarifies that market/watch/buy candidates are advisory and do not authorize transactions.
- Candidate catalog remains **134 unique rules**.

## 1.9.0 RC2 – 2026-09-25

### Added
- RC-only full quality gate rather than a full audit after every small development build.
- In-App Full App Check with structured severity findings.
- Release diff/risk audit, critical journeys/failure injection and UI/runtime matrix.
- Governed AI release review with explainability and privacy/data-minimization boundaries.
- Exact-build RC Evidence Bundle and optional post-release feedback loop.
- Candidate catalog expanded from 121 to **131 unique rules**.

### Preserved
- Stable authority remains 1.8.0.
- RC1 async responsiveness and authoritative-source contracts remain unchanged.
- Runtime evidence remains exact-build scoped.


## 1.9.0 RC1 – 2026-09-17

### Added
- `STD-ASYNC-002` for remote invite/share/access responsiveness; network/backend orchestration must not block interactive UI/MainActor responsiveness and long-running work must expose a visible in-progress state.
- `STD-AUTH-SOURCE-001` for authoritative functional sources; legal/regulatory/normative basis used by a user-facing result must be locally/offline available, version/effective-date identified, exactly citable and externally traceable.
- 1.9.0 RC1 machine-readable catalog expanded from the stable 1.8.0 baseline of 119 rules to **121 unique rules**.

### Clarified
- Root-title adaptive family: peer root screens use one shared title family driven by available viewport/container width; full titles should be preferred over truncation. This clarification does not add a new `STD-*` rule ID.
- `STD-AUTH-SOURCE-001` makes an official external website supplemental only; it must not be the sole access path to the authoritative basis.

### Preserved
- `STD-CLOUD-001` remains the authority for confirmed remote destructive/access success.
- `STD-CLOUD-002` remains the authority for durable retry/reconciliation.
- Stable public authority remains 1.8.0 until 1.9.0 is promoted.

### Reference adoption
- Strážca Termínov Build 120 Phase 14A R12 is the first implementation reference for `STD-ASYNC-002`.
- Lex Drive Build 232 is the first implementation/reference case for `STD-AUTH-SOURCE-001` and offline legal citation behavior.

## 1.8.0 – 2026-09-15

### Released
- Promoted the validated 1.8.0 RC2 machine-readable rule set to stable authority.
- Stable catalog remains **119 rules**: 96 inherited from 1.7.0, 12 formalized RC1 commitments and 11 RC2 hardening rules.
- Finalized metadata, release documentation and stable tag target `standard-v1.8.0`.

### Clarified
- `STD-SECURITY-001`: biometrics are the primary local app-lock mechanism when enabled.
- Biometric unavailability, lockout or failure must support fallback to system device authentication using the device passcode/password.
- A separate app PIN must not be required merely to enable biometrics; it may remain optional where product-specific value exists.

### Adoption
- Existing 1.8.0 RC2 adopters do not gain a new rule ID; they must re-audit the clarified `STD-SECURITY-001` behavior.

## 1.8.0 RC2 – 2026-09-12

### Integrated
- First fully integrated machine-readable candidate in the 1.8 line.
- Preserves the exact 96-rule 1.7.0 baseline metadata.
- Formalizes 12 commitments published in the RC1 prerelease scope.
- Adds 11 new cross-app hardening rules.
- Expands the conformance catalog to **119 unique rules**.

### Added
- async stale-completion protection,
- deterministic derived-state rebuild ordering,
- cloud remote-truth and durable reconciliation,
- corrupt persisted-state recovery,
- relationship-aware deletion,
- production-to-candidate upgrade gate,
- deterministic-engine automated regression coverage,
- disabled-feature/permission parity,
- exact-build runtime evidence,
- compact-surface content priority and destination integrity.

### Corrected
- Documents the RC1 integration gap: RC1 release notes declared 108 rules while the tagged machine files remained on the 1.7.0/96-rule baseline.

## 1.8.0 RC1 – 2026-09-05

### Published scope
- Localization-first architektúra a stable semantic localization keys.
- Locale-aware formatting and pluralization.
- Optional in-app language selector with Automatic/System mode.
- No data migration/raw-ID change solely from language switching.
- Localized search parity and storefront independence.
- Release-package root hygiene.
- Single-device Xcode ↔ TestFlight/App Store ↔ Xcode continuity.
- Production backend schema/config readiness and Production smoke.
- Server-side vs binary fix distinction.
- Representative real-volume performance testing.

## 1.7.0 – 2026-09-02

### Released
- Promoted RC3 to the active IbaJuraj Application Standard 1.7.0 after cross-app adoption and runtime review across Peňaženka Kariet, Strážca Termínov, Lex Drive and Kalkulačka 2v1.
- Preserved the validated RC3 normative rule set without adding a new RC4 or changing rule semantics during final promotion.
- Finalized active metadata, release documentation and validation expectations for tag `standard-v1.7.0`.

### Included
- Whole-App Adaptive Layout and Viewport Edge Utilization contracts.
- Native/Custom Bottom Navigation and Screen-Family Audit contracts.
- Shared About, Appearance and machine-verifiable conformance contracts.
- Single Header Ownership, No Duplicate Heading, Coherent Sheet Header and System Chrome Ownership contracts.
- Conformance catalog with 96 stable `STD-*` rules.

## 1.7.0 RC3 – 2026-08-29

### Added
- Single Header Ownership Contract.
- No Duplicate Heading Contract.
- Coherent Sheet Header Contract.
- System Chrome Ownership Contract.
- Conformance catalog expanded from 92 to 96 stable `STD-*` rules.

### Clarified
- navigation titles and section headings must have distinct semantic roles,
- a sheet must not reserve an empty system navigation band above a second custom title,
- platform-owned chrome such as the Home Indicator must not be visually imitated by the app.

## 1.7.0 RC2 – 2026-08-29

### Added
- Viewport Edge Utilization contract for top, bottom and horizontal bounds.
- Shared root-header top-anchor baseline of safe area + 0–4 pt.
- Explicit distinction between bottom chrome position and scroll content clearance.
- Safe custom bottom-bar use of bottom safe-area region with Home Indicator protection.
- Screen-family inventory and release-blocking family audit.
- Adaptive density, state-geometry stability and layout-performance requirements.
- Keyboard avoidance and bottom-chrome coordination requirements.
- Reduce Transparency fallback contract for translucent/material surfaces.
- `allCapabilities` condition support in the conformance engine.
- Validator enforcement of required screen families.

### Clarified
- empty space caused by little content is not a defect; unexplained fixed edge waste is,
- peer root screens align relative to safe area, not to screenshots or absolute device coordinates,
- native tab bars remain platform-owned; custom bars may use safe-area penetration when safe,
- whole-app audit applies to root, settings/about, detail, form, search, sheet, fullscreen and state families where applicable.

## 1.7.0 RC1 – 2026-08-28

### Added
- Whole-App Adaptive Layout Contract.
- Bottom Navigation & Floating Tab Bar Contract.
- About cross-app version/display contract.
- Live appearance-selection contract.
- Stable `STD-*` conformance rule IDs.
- Machine-readable `CONFORMANCE_CATALOG.json`.
- `STANDARD_CONFORMANCE.json` template/schema.
- Cross-app `validate-app-conformance.py`.
- Shared UI/accessibility test identifiers.
- Adaptive runtime matrix for small/regular/large iPhone and iPad where applicable.

### Clarified
- design-token fixed values are allowed; device-specific layout frames are not a substitute for container geometry,
- adaptivity includes reasonable use of available space, not only avoiding clipping,
- custom floating navigation baseline is adaptive, not a rigid 60–66 pt frame,
- static PASS is not runtime proof.

### Inherited
All 1.6.4 requirements remain in force unless explicitly superseded.
