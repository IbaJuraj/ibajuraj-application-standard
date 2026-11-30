# Central C-04 positive pilot for Standard 1.9.0 — 30 Nov 2026

**Scope:** real-app evidence validator integration, not full Calculator conformance. This public record has no raw screenshots, xcode binaries, private credentials or user records.

- Original raw evidence archive retained privately in IbaJuraj Library: `C04_R10_RC4_EVIDENCE.zip`, SHA-256 `d3f0476cb6a66d5b5a3485670db3ace70661003ebafec16f93ab64ffd192b695`. The original `validator.log` and hashed primary artifacts were reviewed.
- Calculator 1.15.0 Build64 R10, source snapshot digest `617647d45091fd54c8f5f74ac6a48253ae3f42c5495a30d2ec8e73522371e736` / 94 files verified by owner after testing. Compiled-source snapshot at test instant is not cryptographically attested by `.xcresult` alone.
- XCTest 30 Nov, 08:07 CET: **62/62 Success**, TestErrors/Issues 0; Swift6 build warnings remain 21.
- Original screen: 5 × 6 = 30 at 08:15; separate About screen 1.15.0/Build64/Standard1.8.0. Owner reports R10 installed first; PNG alone does not prove exact device OS or binary hash.
- Real RC4 validator: `PENDING/exit 2` (not FAIL), `applicable MUST 95 / evidence PASS 2 / rule pending 93 / screen pending 6`. Unit `STD-TEST-001` and separately positive `SCREEN-ROOT` accepted; one of the two rule-counted passes is static `STD-CONF-001`.
- Historical helper runner falsely emitted HOLD due to `evidence PASS >= 3` guard even though the ROOT screen family is counted independently. Validator itself worked as designed.

**Central C-04:** PASS for required positive native+UI pilot; other application runtime release gates remain pending. No fabricated PASS, no automatic app publication. Promotion of the Standard further requires C-07 exact-head CI and owner authorization.
