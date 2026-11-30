# C-05 — Formálne uzatvorenie centrálneho registra piatich aplikácií

**Dátum:** 29. 11. 2026  
**Rozsah:** výhradne `IJAS-0041 / C-05`; Standard 1.9.0 RC4, 138 pravidiel.  
**Výsledok:** `CENTRAL C-05 DOCUMENTATION / STATUS REGISTER COMPLETE`; **nie je** to vyhlásenie súladu piatich aplikácií, nie PASS C-04 ani finálne schválenie C-07.

## Metóda a pôvod

1. Posledný doložený audit piatich konkrétnych októbrových ZIPov 22. 10. 2026, súbor `IbaJuraj_Standard_RC4_C04_C05_Actual_Evidence_and_Source_Capability_Audit_2026-10-22.md` a register `C05_Capability_Register_2026-11-08.json`.
2. **Opätovné read-only fyzické overenie 29.11.:** Kalkulačka 64 R6, TradeBook 280 a Lex Drive 325 majú pôvodné SHA256, ZIP CRC PASS, zodpovedajúce manifesty. Strážca 135 R2 a Peňaženka 94 R8 zostávajú **historický zdrojový audit 22.10.**, originálne ZIPy sme pri tejto uzatváracej kontrole znovu neotvorili; nepovažovať ich za čerstvo overený source.
3. Aktualizácia aktuálnych stavov podľa najnovších projektových handoffov zo dňa 29.11./28.11. *neprenáša* zistenia ani test PASS na novšie buildy.
4. Každá z 45 položiek má explicitný zdrojový úsudok, otvorený app acceptance stav a vlastníka. „Nenájdená funkcia“ = **PENDING scope**, nie `FALSE`, nie `N/A` a nie dôkaz neprítomnosti. Ak chýba zdrojovo potvrdené N/A, ponechávame PENDING s povinnosťou revízie na vlastnom app RC.

## Zdrojová mapa schopností

**Legenda:** **Z** = funkcia zdrojovo doložená, vykonávacie testy stále PENDING; **R** = funkcia doložená, identifikovaný rozpor/gap; **?** = scope/aplikovateľnosť zostáva PENDING, nesmieme si domyslieť N/A.

| Aplikácia / zdrojový baseline | Záloha | Obnova | Zdieľanie | Aktualizácie | On-device AI | Cloud AI | AI review | Vlastný jazyk | Normatívne zdroje |
|---|---|---|---|---|---|---|---|---|---|
| Kalkulačka 2v1 — 1.15.0 64 R6 | ? | ? | ? | ? | ? | ? | ? | Z | ? |
| TradeBook — 2.1.0 280 | Z | Z | ? | ? | Z | ? | Z | ? | ? |
| Strážca Termínov — 1.62.0 135 R2 | Z | Z | Z | R | ? | ? | ? | ? | ? |
| Peňaženka Kariet — 1.6.0 94 R8 | Z | Z | Z | Z | ? | ? | ? | Z | ? |
| Lex Drive — 1.23.0 325 | ? | ? | ? | ? | R | ? | ? | ? | Z |

**Počty 45 evidovaných polí:** 14 zdrojovo Z; 2 R; 29 ?.

## Päť oddelených aplikačných brán (všetky APP PENDING)

- **Kalkulačka (audit B64 R6):** natívny `.xcresult` 52/52 PASS je historicky doložený, C-04 kladný UI/runtime dôkaz prijatý validátorom stále PENDING. Voice2 „mínus“ na iPhone neopravené. Novší B64 R10 nie je R6 audit.
- **TradeBook (audit B280):** backup/restore a podmienečná Foundation Models AI + Release Inspector zdrojovo prítomné; B280 v ZIP bez conformance manifestu; novší B300/Identity Fix a bezpečné párovanie, obnova, finančný as-of stále bez app RC certifikácie.
- **Strážca Termínov (audit B135 R2):** backup/restore, CKShare a UpdateService zdrojovo prítomné; historický `AppUpdateService` mal čas poslednej kontroly zapisovaný pred HTTP a nepotvrdený per-version snooze. Novšia PUBLIC 1.62.0 B152 R56 a hotfix 1.62.1 B153 R57 tieto staré riadky automaticky nepotvrdzujú ani neopravujú. Hotfix Data Safety má native/iPhone dôkazy PENDING; zdieľanie/obnova zostávajú vlastné app brány.
- **Peňaženka Kariet (audit B94 R8):** backup/restore, CK zdieľanie a update service v zdroji; manifest označuje `build=93` pri B94 ZIPe, takže exact-build app compliance PENDING. Dva účty, edit/revoke a obnova na druhom zariadení neprešli plnou akceptáciou.
- **Lex Drive (audit B325):** podmienečne dostupná `FoundationModels` cesta v kontraste s `hasOnDeviceAI=false`/`hasGeneratedAssistance=false`, nenormovať N/A. Remote rollback právneho balíka nie je používateľská prenosná záloha. Novší B332 diagnostický klient a Reports API staging HOLD sa z B325 auditu necertifikujú.

## Governance rozhodnutie C-05

**C-05 = `REGISTER_COMPLETE / CENTRAL DOCUMENTATION GATE PASS`** z hľadiska existencie úplnej, poctivo stavovo klasifikovanej source-backed matice a jednoznačnej zodpovednosti. Ide o administratívne uzavretie centrálneho registra, nie o dôkaz funkčného súladu.

- `TRUE` je v tomto registri len *zdrojová existencia*, nie runtime PASS.
- `FALSE`/`N/A` nie sú udelené z dôvodu absencie finálneho scope dôkazu; otvorené zostáva `PENDING` pre budúci exact-build manifest príslušnej aplikácie.
- Rozpory a unknown sú vlastnými aplikačnými release obligations, ktoré podľa `IJAS-0041` neblokujú **samy osebe** centrálnu promotion, ak zostávajú správne evidované. Centrálna `C-04` má stále vlastný neodpustiteľný pozitívny test.
- Vydanie Standardu **nie je povolené** bez C-04, C-07 a nového osobitného owner approval na merge/tag. Žiadny app runtime ani správanie používateľských dát sa týmto dokumentom neotestovalo alebo nezmenilo.

**Referencie:** `Proposals/IJAS-0041-central-standard-promotion-vs-app-release-adr.md`, `RELEASE_CHECKLIST_1.9.0_RC4.md`, `C05_Formal_Capability_Register_2026-11-29.json`, source audit 22.10., aktuálne handoffy `/IbaJuraj/<Projekt>/MASTER_HANDOFF_CURRENT.md`.
