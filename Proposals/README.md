# Návrhy zmien

Tento priečinok obsahuje návrhy na zmenu IbaJuraj Application Standardu.

## Stav návrhu

Každý návrh používa jeden zo stavov:

- `proposed` – čaká na posúdenie,
- `accepted` – schválený, ešte nemusí byť vydaný,
- `rejected` – zamietnutý,
- `superseded` – nahradený novším návrhom,
- `implemented` – zahrnutý do vydanej verzie štandardu.

## Názov súboru

```text
IJAS-0001-strucny-nazov.md
```

Číslo je jedinečné a nemení sa.

## Proces

1. Skopírujte `TEMPLATE.md`.
2. Popíšte opakovaný problém a dotknuté aplikácie.
3. Navrhnite MUST, MUST NOT, SHOULD, SHOULD NOT alebo MAY.
4. Uveďte migráciu, riziká a možnosti automatickej kontroly.
5. Po schválení aktualizujte štandard a changelog.

- `IJAS-0006-shared-settings-support-about-geometry.md` – Accepted; presná family-wide geometria Nastavení, Kontakt a O aplikácii pre 1.4.0.
- `IJAS-0008-family-interaction-density-and-source-hygiene.md` – accepted for Standard 1.5.0.
- `IJAS-0009-neutral-surface-and-text-color-contract.md` – accepted for Standard 1.5.1.
- `IJAS-0010-user-selected-theme-surface-and-accent-contrast.md` – implemented in Standard 1.5.2.
- `IJAS-0012-header-family-alignment-contract.md` – Header Family Alignment Contract (implemented in Standard 1.6.2); ID zostáva historicky rezervované pre tento návrh.
- `IJAS-0013-navigation-surface-clearance-and-pinned-header-eligibility.md` – implemented in Standard 1.6.3.
- `IJAS-0014-verified-ai-generated-assistance-and-feedback.md` – implemented in Standard 1.6.3.
- `IJAS-0015-authoritative-data-traceability-and-safe-relevance.md` – implemented in Standard 1.6.3.
- `IJAS-0016-runtime-regression-and-debug-isolation.md` – implemented in Standard 1.6.3.
- `IJAS-0025-localization-first-architecture-and-territory-independence.md` – proposed for Standard 1.7.1; localization-ready architecture, semantic keys, locale-aware formatting/pluralization and separation of supported languages from App Store territories.
- `IJAS-0026-release-package-root-hygiene-and-build-history-archive.md` – proposed for Standard 1.7.1; spoločný kontrakt čistoty release rootu a archivácie historických build/runtime dokumentov.
- `IJAS-0027-single-device-development-release-data-continuity.md` – proposed for Standard 1.7.1; zachovanie stabilných lokálnych dát a oddelenie environment-specific cloudových väzieb pri striedaní Xcode ↔ App Store/TestFlight na jednom fyzickom zariadení.
- `IJAS-0033-authoritative-source-offline-citation-contract.md` – accepted for Standard 1.9.0 RC1; autoritatívny právny/regulačný podklad musí byť dostupný lokálne/offline, verzovaný a spätne dohľadateľný; externý oficiálny web je iba doplnkový zdroj.
- `IJAS-0042-async-remote-invite-responsiveness.md` – accepted for Standard 1.9.0 RC1; remote invite/share/access flow nesmie blokovať interaktívnu odozvu UI/MainActor. Historické draft aliasy `IJAS-0012` a `IJAS-0034`; norma `STD-ASYNC-002` zostáva nezmenená.

- `IJAS-0035-release-candidate-quality-gate-intelligent-self-audit.md` – accepted for Standard 1.9.0 RC2; RC-only full audit, In-App Full App Check, release diff/risk audit, resilience/UI matrix, AI governance, Evidence Bundle and post-release feedback loop.
- `IJAS-0036-ai-runtime-provider-safety-controlled-adaptation.md` – accepted for Standard 1.9.0 RC3; konsoliduje AI do siedmich kontraktov a pridáva provider/runtime fallback, input-output safety/regression a kontrolovanú adaptáciu/self-learning.

- `IJAS-0037-portable-backup-scope-and-integrity.md` – accepted for RC4 candidate; portable archive, integrity and secret handling.
- `IJAS-0038-safe-restore-cross-device-rollback.md` – accepted for RC4 candidate; preflight, checkpoint/rollback and isolated device restore proof.
- `IJAS-0039-cloud-sharing-recipient-content-parity.md` – accepted for RC4 candidate; delivered content and two-account lifecycle distinct from invitation.
- `IJAS-0040-app-update-notice-contract.md` – accepted for RC4 candidate; channel identity, successful-check retry and per-version snooze.
- `IJAS-0034-release-communication-and-store-metadata.md` – accepted on main by PR #14, 27.11.2026; `STD-RELEASE-COMMS-001` normatívne odložené do nasledujúcej minor po 1.9.0, nie súčasť 138 RC4 pravidiel.
