# IbaJuraj Application Standard

**Verzia pripravovaného PATCH balíka:** 1.9.1  
**Stav balíka:** REVIEW CANDIDATE — metadáta predpokladajú budúcu aktívnu 1.9.1 až po samostatnom schválení merge/tag; ešte nie je zverejnená.  
**Príprava:** 30. novembra 2026  
**Vlastník:** IbaJuraj  
**Posledná publikovaná stabilná autorita:** 1.9.0 (`standard-v1.9.0`)  
**Predchodca kódu:** P1 oprava z PR #17 (`7f9df189632c2c34b8a6cd939e8823385e77c1f9`).

> **PATCH 1.9.1** opravuje len validáciu voliteľného vnoreného `report.app.sourceRevision` a zjednocuje identitu/versionované dokumenty balíka. Všetkých **138 normatívnych pravidiel, ich ID, úrovne a aplikovateľnosť sú nezmenené** oproti vydanej 1.9.0. Nemení sa žiadna aplikácia ani jej dátové úložisko. Staršie informácie o RC1–RC4 v nasledujúcich sekciách dokumentujú **históriu vydania 1.9.0**, nie nový rozsah 1.9.1. Tento súbor nie je potvrdenie publikácie.

## Návrh následnej normatívnej revízie — Settings UI 1.0 (NEPUBLIKOVANÝ)

Tento zdrojový návrh je odvodený z izolovaného PATCH 1.9.1 PR #18 HEAD `79732b8913f8de7da9166bad6333eadc02464306`. **Nie je súčasťou schváleného PATCH rozsahu 1.9.1**; pôvodné historické hlavičky nižšie patria jeho base. Nová normatívna verzia musí byť určená samostatným governance rozhodnutím. Navrhované konkretizácie existujúcich pravidiel (bez nových ID a bez zmeny aplikačných podmienok):

- **STD-SETTINGS-001:** Aplikácia s Nastaveniami MUSÍ zachovať relatívne poradie podporovaných neprázdnych skupín a spoločných položiek podľa `SETTINGS_UI_SPECIFICATION.md` a `SETTINGS_UI_PROFILE.json`. Nepodporovanú položku vynechať, nie simulovať. Jazyk, ak je podporovaný, je prvý; Vzhľad nasleduje; haptika zostáva v Aplikácii. Novinky pred Kontaktom, O aplikácii posledné. Vývojárske funkcie mimo bežného menu. Správa údajov MÔŽE byť zlúčená do Údajov a zabezpečenia pri malom rozsahu.
- **STD-SETTINGS-002:** Ak je podporovaný vzhľad, MUSÍ byť prístupný v samostatnom podmenu Vzhľad. Režim zobrazenia pred prispôsobením; téma → farba tlačidiel → ikona, iba ak podporované; reset vzhľadu na konci s potvrdením rozsahu. Zmena nesmie rozbiť navigáciu ani meniť iné údaje.
- **STD-COMPONENT-001/003/004/005:** Rovnaké sémantické roly používajú jednotné identifikátory a referenčné komponenty. Adaptívne tokeny v `DESIGN_TOKENS.md`; nevyžadovať rigidný rozmer. Stav, výber, interná navigácia a externý odkaz majú rozdielne roly.
- **STD-APPEARANCE-001/002/003:** Živá zmena, správny výber, trvalé uloženie a stabilná navigácia. Reset je viazaný iba na vzhľad; systémový výber ikony sa zapisuje po potvrdení OS; ak OS poskytuje potvrdený výber, zjednotiť stav pri otvorení aplikácie a príslušných podmenu bez automatickej požiadavky na zmenu ikony; neznámy stav neprepisovať.
- **STD-HEADER-002:** Názov sekcie MUSÍ spresňovať obsah, nie opakovať názov navigačnej obrazovky (napr. Aktualizácie aplikácie → Stav kontroly).
- **STD-ABOUT-001 až 006:** O aplikácii zostáva posledná bežná položka; existujúci kontrakt identity, privacy a support ostáva záväzný. Odkaz na Kontakt smeruje na rovnaký autoritatívny cieľ. Ak aplikácia umožňuje zmenu ikony, O aplikácii a výber ikony používajú zhodný aktuálny potvrdený stav.
- **STD-UPDATE-001:** Ak aplikácia disponuje upozorneniami na aktualizácie, referenčný manuálny a automatický check patrí do skupiny Aktualizácie. Zachovať všetky pôvodné podmienky kanála, časov, cache, verzovania, chýb a neblokovania. TTL/retry sú referenčné, nie nové univerzálne fixné hodnoty. Oddeliť aktualizáciu obsahu.
- **STD-UI-001:** RC matica MUSÍ pre príslušné funkcie doložiť poradie, všetky routy, návrat, živú zmenu a reset, adaptivitu, stavové varianty, zhodu lokalizácie a prístupnosť. Samotná statická mapa nie je UI/runtime dôkaz.

Všetkých 138 objektov katalógu je zámerne nezmenených. Pred vydaním budúcej verzie prehodnotiť verziu, schému, template, migráciu, testovacie matice, manifest, validator evidence contract a autentickú aplikovateľnosť na každom projekte. Žiadne nové automatické PASS. Autorita pre súčasné aplikácie ostáva vydaný 1.9.0, kým nedôjde k explicitnej adopcii ďalšieho vydania.


## 1. Záväznosť

Pravidlá `MUST`/`MUST NOT` sú povinné iba vtedy, keď sú **aplikovateľné na deklarované funkcie a fázu kontroly**. Neuzavretá release-blocking povinnosť blokuje príslušný Release Candidate bez platnej ADR výnimky. `SHOULD` vyžaduje zdôvodnenie, nie automatické blokovanie. Neaplikovateľné pravidlá sú N/A. Rozlišujú sa kontrolné fázy `development`, `release-candidate`, `post-release`; spätnokompatibilné CLI bez `--phase` volí konzervatívne `release-candidate`. Vydávací workflow MUSÍ spustiť `--phase release-candidate` explicitne, a nie vývojový režim. Žiadne označenie `implemented`, cesta k testu alebo existujúci textový súbor samy osebe nedokazujú test PASS.

Od publikovania stabilnej verzie 1.9.0 sa jej pravidlá aplikujú iba na explicitné adopcie jednotlivých aplikácií. PATCH 1.9.1 nepridáva žiadne nové pravidlá a **automaticky neprepína** staršie buildy ani ich konformitné dôkazy.

## 2. Historická integrácia 1.9.0 (pôvod RC1–RC4; v 1.9.1 bez zmeny)

1.9.0 má **138 pravidiel**:
- 119 pravidiel zdedených zo stabilnej 1.8.0 bez zmeny ich významu,
- 2 pravidlá pridané v RC1: `STD-ASYNC-002` a `STD-AUTH-SOURCE-001`,
- 10 pravidiel pridaných v RC2 pre Release Candidate Quality Gate a Intelligent Self-Audit,
- 3 pravidlá RC3: `STD-AI-005`, `STD-AI-006` a `STD-AI-007`,
- 4 nové pravidlá RC4: `STD-BACKUP-001`, `STD-BACKUP-002`, `STD-SHARE-001`, `STD-UPDATE-001`.

RC3 zároveň **nemení identitu existujúcich `STD-AI-001` až `STD-AI-004`**, ale spresňuje a konsoliduje ich význam tak, aby sa neprekrývali a aby pokrývali všeobecné AI použitie, nie iba Release Inspector.

Plný whole-app audit sa **nevyžaduje po každom malom vývojovom builde**. Je povinný pri builde explicitne nominovanom ako Release Candidate pre App Store/store/produkčné nasadenie.

Referenčná implementačná architektúra sa nazýva **IbaJuraj Release Inspector / Quality Engine**. Názov ani zdieľanie kódu nie sú normatívne; normatívne sú správanie, rozsah, dôkazy a release gate.

RC2 zachováva root-title family clarification z RC1 bez nového rule ID.

## 3. Async remote contract

### STD-ASYNC-002 — Remote invite/share/access responsiveness — MUST

Ak aplikácia vykonáva vzdialené invite/share/access operácie, ktoré môžu čakať na sieť alebo backend, tieto operácie NESMÚ blokovať interaktívnu odozvu UI/MainActor.

Platí najmä:

- remote orchestration má bežať na dedikovanom actor/executor alebo ekvivalentnej non-UI izolácii,
- otvorenie invite/access obrazovky NESMIE čakať na dokončenie remote prípravy,
- dlhšie operácie MUSIA mať viditeľný progress stav (`Pripravujem…`, `Ruším…` alebo ekvivalent),
- zvyšok obrazovky má zostať interaktívny, pokiaľ tomu nebráni bezpečnostná alebo dátová konzistencia,
- retry a reconciliation MUSIA prebiehať asynchrónne,
- úspech remote destructive/access mutácie sa naďalej smie prezentovať až po potvrdenej remote truth podľa `STD-CLOUD-001`,
- dočasné zlyhania musia zachovať retry/reconciliation podľa `STD-CLOUD-002`,
- runtime audit musí zahŕňať create/publish, cancel/revoke a retry/reconcile flow, ak ich aplikácia podporuje.

Referenčný dôvod zavedenia: runtime audit Strážca Termínov Build 120 Phase 14A R12, kde CloudKit invite/cancel flow vykazoval približne 10-sekundový UI lag pri orchestration izolovanej na `MainActor`.

Schválený návrh: `Proposals/IJAS-0042-async-remote-invite-responsiveness.md`.

## 4. Authoritative source contract

### STD-AUTH-SOURCE-001 — Authoritative functional source is verifiable with appropriate offline/freshness contract — MUST

Ak aplikácia používa právny, regulačný alebo iný autoritatívny zdroj ako súčasť funkčného používateľského výsledku, MUSÍ rozlíšiť dve triedy podkladov:

- **Verzované normatívne alebo referenčné podklady** (napr. použité ustanovenie zákona): použité znenie/citácia MUSÍ byť lokálne/offline dostupné spolu s verziou či časovou účinnosťou, aby výsledok zostal preskúmateľný bez internetu.
- **Živé externé dáta** (napr. cena, online stav API, trhová správa): aktuálne dáta sa NEMUSIA deklarovať ako offline aktuálne. MUSÍ byť uvedený zdroj, čas získania, dostupná časová identita/freshness, prípadne uložený použitý snapshot; pri výpadku sa údaje označia ako nedostupné/zastarané a NESMÚ predstierať živý overený stav.

Spoločné požiadavky pre obidve triedy:
- MUSÍ jasne identifikovať zdroj a konkrétnu použitú časovú/verznú identitu,
- MUSÍ pri právnom alebo obdobne normatívnom obsahu sprístupniť presnú citáciu alebo doslovné znenie ustanovenia, z ktorého výsledok vychádza,
- MUSÍ uviesť účinnosť alebo verziu použitú pri výsledku, ak sa zdroj v čase mení,
- MUSÍ uchovať alebo sprístupniť dátum/verifikačnú stopu overenia, ak aplikácia používa verifikovaný obsah,
- pri statickom/normatívnom podklade externý oficiálny odkaz MÔŽE byť doplnkový, ale NESMIE byť jediným spôsobom zobrazenia použitého ustanovenia; pri dynamickom externom podklade MUSÍ byť zachovaná identita zdroja a dostupná overiteľná stopa použitého vstupu,
- používateľský názov, skrátený opis alebo praktické vysvetlenie NESMIE nahradiť identifikáciu autoritatívneho podkladu.

Konkrétna informačná hierarchia, názvy právnych rolí a vizuálna navigácia zostávajú produktové. Referenčným príkladom je Lex Drive Build 232, kde právny reťazec priestupku musí zostať dohľadateľný na presnú lokálnu/offline citáciu aj bez prístupu na Slov-Lex.

Schválený návrh: `Proposals/IJAS-0033-authoritative-source-offline-citation-contract.md`.

## 5. AI & Generated Assistance Contract

AI pravidlá sa aplikujú capability-aware. Konkrétna implementácia môže používať on-device model, cloudový model alebo hybrid. **Apple Foundation Models / Core AI** sú referenčné on-device implementácie pre Apple platformy, nie povinná technológia Standardu.

### STD-AI-001 — Grounded & verified AI assistance — MUST
Ak aplikácia používa AI alebo generatívny model na interpretáciu otázky, výber podkladov, odvodenie alebo formulovanie faktickej odpovede:

- autoritatívny alebo rozhodovací fakt MUSÍ pochádzať z dôveryhodného zdroja pravdy aplikácie, používateľom dodaných údajov alebo explicitne overeného externého zdroja; model NESMIE byť jediným zdrojom faktu, ak produkt deklaruje overený výsledok,
- ak existuje deterministický resolver, katalóg, register, výpočet alebo overený dátový balík, AI MÁ slúžiť na pochopenie, výber relevantných podkladov, prioritizáciu alebo vysvetlenie; NESMIE potichu nahradiť autoritatívnu doménovú logiku,
- výsledok odvodený z overených podkladov MUSÍ zachovať väzbu na použitý zdroj, verziu alebo dátový snapshot v rozsahu primeranom riziku domény,
- ak sa zmení autoritatívny vstup, snapshot, baseline alebo verzia podkladu, cached AI výsledok NESMIE zostať prezentovaný ako aktuálny bez opätovného overenia alebo explicitného označenia zastaranosti,
- pri časovo citlivých externých dátach (napr. správy, ceny, on-chain udalosti, listingy, token unlocky alebo makro udalosti) MUSÍ byť zachovaná primeraná provenance: identita zdroja, čas publikovania/udalosti ak je známy, čas získania, dotknutý subjekt alebo aktívum a stav freshness/staleness; konfliktné zdroje NESMÚ byť potichu zlúčené do jedného „overeného“ faktu bez pravidla, ktoré konflikt rieši,
- ak sú podklady nedostatočné, konfliktné, neoverené alebo je relevance pod bezpečným prahom, aplikácia NESMIE prezentovať najbližší nesúvisiaci výsledok ako spoľahlivú odpoveď; MÁ vyžiadať doplnenie, použiť bezpečný fallback alebo oznámiť nedostatok podkladov.

### STD-AI-002 — User transparency, fallback & feedback — MUST
Používateľ MUSÍ vedieť rozlíšiť generované vysvetlenie alebo odporúčanie od autoritatívneho podkladu tam, kde toto rozlíšenie ovplyvňuje dôveru alebo rozhodnutie.

- ak je AI iba rozšírením existujúcej funkcie, nedostupnosť modelu NESMIE zablokovať základný deterministický workflow,
- ak je AI samotnou podstatou funkcie a fallback nie je možný, závislosť MUSÍ byť používateľovi zrozumiteľná,
- zdrojový detail alebo deterministický podklad MÁ zostať dostupný, ak doména vyžaduje overiteľnosť,
- feedback, diagnostický kontext, prompt alebo používateľské dáta NESMÚ byť odoslané automaticky bez zodpovedajúceho produktového dôvodu; používateľ MUSÍ vidieť alebo vedieť pochopiť rozsah prenášaného kontextu,
- interné mock odpovede, test fixtures, developer prepínače a neprimeraná confidence diagnostika NESMÚ presiaknuť do bežného produkčného UI.

### STD-AI-003 — Advisory, explainable and read-only-by-default AI — MUST
AI je predvolene **read-only poradná vrstva**.

- materiálny AI nález alebo odporúčanie MUSÍ mať dôvod, podporný kontext alebo dôkaz a primerané vyjadrenie istoty/neistoty,
- AI MÔŽE vysvetľovať, prioritizovať, klasifikovať, navrhovať opravu alebo pripraviť kandidátsku akciu,
- AI NESMIE potichu meniť produkčné dáta, obsah, kód, finančný ledger, bezpečnostné hranice ani deterministické pravidlá,
- zápisová, deštruktívna, finančná, bezpečnostná alebo inak materiálna akcia vyžaduje samostatný autorizovaný krok podľa produktového rizika,
- market/watch/buy candidate, sentiment, opportunity score alebo obdobný obchodný signál je poradný výstup a sám osebe NESMIE znamenať oprávnenie vykonať transakciu; vykonanie obchodu patrí do samostatnej `action-capable` cesty s explicitnou autorizáciou a príslušnými bezpečnostnými pravidlami,
- AI NESMIE byť jediným základom finálneho Release Inspector PASS/FAIL; AI-only blocking finding vyžaduje deterministické potvrdenie alebo explicitné ľudské potvrdenie.

### STD-AI-004 — Privacy, data minimization & secret handling — MUST
AI vstupy MUSIA používať syntetické, anonymizované, sanitizované alebo inak minimalizované dáta ako predvolený režim primeraný funkcii.

- secrets, credentials, API keys, authentication tokens a ekvivalentný citlivý materiál sa modelu NESMÚ odosielať,
- logy, screenshoty, importované datasety a voľný text sa pred cloudovou AI analýzou MUSIA sanitizovať, ak môžu obsahovať súkromné alebo identifikačné údaje,
- AI/provider credentials MUSIA byť uložené v Keychaine alebo ekvivalentnom secure store; NESMÚ byť v source code, UserDefaults, exportoch ani logoch,
- cloudové API credentials MUSIA používať najmenší potrebný rozsah oprávnení a majú byť revokovateľné/rotovateľné,
- ak provider podporuje privacy-preserving retention alebo non-storage režim vhodný pre funkciu, implementácia ho MÁ preferovať.

### STD-AI-005 — Provider, runtime & graceful fallback — MUST
Aplikácia s AI MUSÍ explicitne modelovať runtime provider a dostupnosť.

- používateľ alebo diagnostika MUSÍ vedieť rozlíšiť, či funkcia beží on-device, v cloude alebo hybridne, a ktorý provider/modelový profil je použitý v rozsahu primeranom produktu,
- on-device riešenie sa MÁ preferovať, ak poskytuje dostatočnú kvalitu a významne zlepšuje súkromie, dostupnosť, latenciu alebo náklady; cloud nie je zakázaný, ak je pre funkciu vhodnejší alebo je jej podstatou,
- aplikácia MUSÍ pred použitím lokálneho modelu rozlišovať aspoň podporu/capability, runtime readiness a reálnu použiteľnosť pri požiadavke; stav typu „model podporovaný“ NESMIE byť prezentovaný ako „model pripravený“ a dočasné `notReady` NESMIE byť zamieňané za trvalú nepodporu,
- ak provider/runtime deklaruje pripravenosť, ale úspešné vykonanie nie je garantované, implementácia MÁ podľa rizika použiť lightweight probe/warm-up alebo bezpečne zachytiť prvé execution zlyhanie bez poškodenia hlavného workflow,
- retry/refresh ovládanie NESMIE používateľovi predstierať, že aplikácia vie vynútiť stiahnutie alebo aktiváciu systémového modelu, ak túto schopnosť platforma neposkytuje,
- timeout, offline stav, rate limit, quota, billing, model-unavailable a provider failure NESMÚ rozbiť hlavný workflow; používateľ dostane zrozumiteľný lokalizovaný stav a bezpečný retry/fallback, ak existuje,
- fallback MÔŽE byť iný model alebo lokálny deterministický mechanizmus; ne-generatívny/deterministický fallback MUSÍ byť v diagnostike alebo používateľskom vysvetlení rozlíšiteľný od modelovej AI a NESMIE byť prezentovaný ako generatívny model,
- ak je cloudová AI iba doplnková, jej nepripojenie NESMIE blokovať základnú funkciu,
- AI provenance MUSÍ vedieť zachytiť aspoň provider, model alebo modelový profil, on-device/cloud/hybrid režim, `runtimeKind`, `fallbackKind`, čas a verziu prompt/contract konfigurácie bez uloženia secretu.

### STD-AI-006 — Untrusted input/output, evaluation & rollback — MUST
AI vstup aj výstup sa považujú za nedôveryhodnú hranicu, kým neprejdú príslušnou validáciou.

- importovaný text, CSV, webový obsah, názvy aktív, poznámky a iný externý obsah sú **dáta, nie inštrukcie**; NESMÚ zmeniť systémové pravidlá, oprávnenia ani tool policy iba tým, že obsahujú prompt-like text,
- structured output MUSÍ byť validovaný proti očakávanej schéme a kritickým sémantickým invariantom pred použitím v deterministickom systéme,
- AI tool calls MUSIA byť obmedzené na explicitný allowlist a minimálne potrebné oprávnenia,
- materiálna AI funkcia MUSÍ mať reprezentatívnu eval/regression sadu pre úspešné, hraničné, low-confidence a failure scenáre,
- zmena modelu, providera, prompt contractu, adaptera alebo významnej tool policy MUSÍ spustiť cielenú regresiu,
- produkčne významná AI konfigurácia MUSÍ byť verziovaná a musí existovať bezpečný rollback na poslednú známu dobrú konfiguráciu.

### STD-AI-007 — Controlled adaptation, learning memory & human reset — MUST
Ak sa AI personalizuje, adaptuje alebo učí z používania:

- learning/personalization pamäť MUSÍ byť oddelená od autoritatívneho source of truth a jej reset NESMIE meniť primárne používateľské dáta,
- musí byť dohľadateľné, z akého potvrdeného alebo overeného signálu sa adaptácia odvodila; nepotvrdená domnienka modelu NESMIE sama nadobudnúť status naučeného faktu,
- nový vzor alebo candidate rule, ktorý môže ovplyvniť finančný výpočet, bezpečnosť, právny/autoritatívny výsledok alebo Release Inspector, MUSÍ pred produkčnou aktiváciou prejsť validáciou a primeraným ľudským potvrdením,
- learning lifecycle MUSÍ rozlišovať najmenej `candidate → confirmed → active/usable → revoked/reset` alebo ekvivalentné stavy; samotné uloženie kandidáta NIE JE aktivácia ani potvrdenie faktu a kandidát NESMIE meniť autoritatívny výsledok, ledger, release gate alebo bezpečnostné pravidlá,
- adaptácia MUSÍ byť auditovateľná, verziovaná a reverzibilná,
- používateľ MUSÍ mať možnosť AI personalizáciu/pamäť vypnúť alebo resetovať, ak ju produkt ukladá,
- AI NESMIE autonómne meniť deterministické pravidlá, bezpečnostné hranice ani oprávnenia.

### Machine-readable AI risk profile
Každá deklarovaná AI funkcia MUSÍ mať v conformance manifeste stabilné feature ID a profil:

- `advisory` — vysvetľuje, sumarizuje alebo prioritizuje,
- `derived` — vytvára odvodený výsledok používaný ďalšou logikou,
- `action-capable` — môže pripraviť alebo vyžiadať tool/action flow,
- `adaptive` — personalizuje sa alebo sa učí z potvrdených signálov.

Profil je metadata pre test scope; nenahrádza konkrétne capability flagy. Execution hodnoty sú `on-device`, `cloud` a `hybrid`.

Každá AI feature deklarácia MUSÍ zároveň uviesť:
- `runtimeKind: model | deterministic` — či primárny runtime používa model alebo deterministický engine,
- `fallbackKind: none | model | deterministic` — aký typ fallbacku sa použije pri nedostupnosti alebo zlyhaní primárneho runtime.

Tieto polia nehovoria, že deterministický fallback je AI; práve naopak, umožňujú diagnostike a conformance vrstve explicitne odlíšiť modelovú AI od ne-generatívneho lokálneho fallbacku.
## 6. Release Candidate Quality Gate & Intelligent Self-Audit

**RC4 scope clarification (historical IDs preserved):** `STD-RELEASE-002/003/004/005` and `STD-SCREEN-002/003/004` are only applicable during an explicit `release-candidate` gate. Regular `development` still expects Build/Test and change-risk regression without running a whole-app release audit. Unexecuted development unit/UI/runtime and screen acceptance appear as PENDING, not a production-release PASS. `STD-SCREEN-001` still requires the screen-family inventory. Invalid version/evidence metadata or tampering remains FAIL in every phase. `post-release` monitoring has its separate capability/phase condition.

**Capability truth / N/A:** On a nominated RC, declare each critical data/security/AI/cloud/share/backup/restore/update capability explicitly as true/false; omission is FAIL, not silent N/A. Source-level verification is still essential: a false value in a manifest alone does not prove a shipped feature is absent. Access-only sharing is different from persistent recipient-shared content.

**SHOULD recommendations:** For an applicable SHOULD, optional `recommendations` records an `adopted` or `deferred` decision with a `reason` for deferral; missing/unsupported decisions and reasons emit review warnings only, never release blockers.



### STD-RELEASE-006 — Release Candidate Quality Gate cadence — MUST
Kompletný whole-app release audit MUSÍ prebehnúť na builde explicitne nominovanom na App Store/store/produkčné odoslanie. Bežné vývojové buildy nepotrebujú celý release audit; postačuje Build/Test a cielená regresia zmenených alebo rizikových oblastí. Materiálna zmena po uzavretí RC gate zneplatňuje release evidence predchádzajúceho buildu a nový RC MUSÍ gate zopakovať.

### STD-DIAG-001 — Developer-only Full App Check or equivalent CI diagnostic — MUST
Každá aplikácia MUSÍ mať pre presný RC build vykonateľný Full App Check, buď ako internú vývojársku diagnostiku, alebo ako ekvivalentný **externý/CI diagnostický proces** s rovnakou kontrolnou pokryvnosťou a dôkazmi. Samostatné diagnostické UI v produkčnej aplikácii NIE JE povinné. Kontrola MUSÍ byť nedestruktívna voči reálnym používateľským dátam a podľa applicability preveriť inicializáciu, persisted-data integrity, migrácie, navigation/destination registry, lokalizačnú integritu, výpočty/business rules, sync/API, deep links a cache/configuration. Write-path testy používajú izolované alebo syntetické fixtures, prípadne reverzibilný testovací kontext. Diagnostický vstup NESMIE byť bežnou produkčnou používateľskou funkciou, pokiaľ produkt výslovne neponúka bezpečnú diagnostiku.

### STD-DIAG-002 — Structured diagnostic findings and severity — MUST
Každý nález MUSÍ mať stabilné ID, dotknutý komponent, očakávaný a pozorovaný stav, dôkaz alebo reprodukčný kontext, vysvetlenie a severity: **BLOCKER / ERROR / WARNING / INFO**. BLOCKER a ERROR blokujú release bez platnej výnimky/ADR. WARNING vyžaduje review. INFO je neblokujúce. Known exceptions MUSIA zostať explicitné a dohľadateľné.

### STD-RELEASE-007 — Release diff and risk-based coverage — MUST
RC audit MUSÍ porovnať kandidáta s posledným reálne publikovaným produkčným/App Store baseline a identifikovať zmeny zdrojového kódu, dátového modelu/schémy, migrácií, konfigurácie, dependencies, UI, lokalizácií a feature flags podľa applicability. High-risk zmeny dostávajú rozšírené testovanie.

### STD-TEST-002 — Critical user journeys and resilience scenarios — MUST
RC gate MUSÍ preverovať reprezentatívne end-to-end používateľské scenáre, nie iba izolované obrazovky. Podľa capabilities zahŕňa reštart/persistenciu a relevantné failure scenáre: offline stav, timeout, zamietnuté oprávnenie, prerušený import/zápis, poškodený vstup, sync failure/conflict a upgrade zo staršieho persisted stavu.

### STD-UI-001 — Release visual/runtime matrix — MUST
Zmenené a high-risk používateľské surfaces MUSIA byť overené na reprezentatívnych device/viewport triedach a podľa applicability v Light/Dark, relevantnom Dynamic Type a podporovaných lokalizáciách. Screenshot/image-diff automatizácia MÔŽE pomáhať, ale nejednoznačný vizuálny nález vyžaduje ľudské review.

### AI review within Release Check
Ak je v RC gate zapnuté `hasAIReleaseReview`, platia všeobecné AI kontrakty `STD-AI-001` až `STD-AI-006`. Release Inspector zostáva deterministickým arbitrom; AI review je poradná vrstva a sama nemôže vytvoriť finálny PASS/FAIL.

### STD-EVIDENCE-002 — RC Evidence Bundle and release baseline — MUST
Každý RC gate MUSÍ vytvoriť exportovateľný Evidence Bundle naviazaný na presnú app version/build a Standard candidate. Bundle obsahuje najmenej súhrn kontrol, findings, exceptions, release diff/risk scope, runtime/UI evidence a AI review summary, ak bola AI použitá. Build reálne publikovaný do produkcie/App Store sa stáva ďalším release baseline.

### STD-POSTRELEASE-001 — Production feedback loop — MUST (post-release, non-blocking pre-release)
Ak aplikácia podporuje post-release monitoring, privacy-respecting crash/error/performance signály MUSIA byť **po produkčnom vydaní** vyhodnotené a významné regresie MUSIA vstúpiť do ďalšieho release baseline a test scope. Toto pravidlo je záväzné v režime `post-release`, no nie je blokujúcim predpokladom na vydanie budúceho RC. Nejde o výnimku z bezpečnosti ani o ospravedlnenie nevyšetrených produkčných regresií.

### Release Inspector modes
- **Development Check** — Build/Test + cielené kontroly; bez povinného celého auditu po každom malom builde.
- **Full App Check** — interný in-app diagnostický sweep.
- **Release Check** — plný RC gate: deterministic + app-specific + user journeys + visual/runtime + release diff + evidence + optional AI review.
- **Post-Release Monitoring** — produkčný feedback loop tam, kde je podporovaný.

Release Check môže byť PASS iba ak sú povinné deterministic/runtime gates PASS, nezostáva unresolved BLOCKER/ERROR bez platnej výnimky, WARNING findings sú reviewnuté, AI findings nie sú použité ako autonómny dôkaz a Evidence Bundle je kompletný.

Schválený návrh: `Proposals/IJAS-0035-release-candidate-quality-gate-intelligent-self-audit.md`.

## 7. Portable Backup, Safe Restore, Shared Content & Update Notice — RC4

Tieto štyri kompatibilné kontrakty sa aplikujú **iba na deklarované schopnosti**. Existujúce `STD-DATA-*`, `STD-CLOUD-*`, `STD-BACKEND-*` a Release Inspector pravidlá ostávajú platné. Spoločné knižnice IbaJuraj DataKit či App Update Kit sú možné referenčné implementácie, nie povinné závislosti.

### STD-BACKUP-001 — Portable backup scope, integrity and secret safety — MUST

Ak aplikácia umožňuje používateľovi exportovať prenositeľnú zálohu (`hasPortableBackup`):

- MUSÍ určiť verziu formátu/schémy a rozsah exportu vrátane databázy, histórie, príloh, nastavení a ostatného relevantného persistovaného stavu; vynechané položky MUSIA byť označené.
- MUSÍ zabezpečiť autentickosť a integritu celého archívu vrátane manifestu; poškodený, skrátený, nekompletný alebo nesprávne autentifikovaný export NESMIE prezentovať ako platný.
- Ak archív obsahuje osobné, finančné alebo citlivé údaje, MUSÍ používať autentifikované šifrovanie, napríklad AES-GCM alebo ekvivalent. Nesenzitívny plaintext archív vyžaduje explicitné rizikové rozhodnutie a NESMIE predstierať šifrovanie.
- Recovery heslo/kľúč MUSÍ byť spravovaný oddelene od exportovaného archívu. Seed frázy, API tokeny, heslá, prihlasovacie údaje, Keychain secrets a recovery kľúče sa NESMÚ neúmyselne dostať do zálohy, logov, diagnostiky ani screenshotov.
- MUSÍ odlíšiť úspešný export a uloženie súboru od prakticky potvrdenej schopnosti obnovy.
- MUSÍ mať relevantné jednotkové/integritné testy manifestu, chybného kľúča, úplnosti a konzistentného snapshotu. Konkrétna SQLite technológia NIE JE povinná pre iné databázy.

### STD-BACKUP-002 — Safe restore preflight, rollback and cross-device proof — MUST

Ak aplikácia umožňuje obnoviť používateľské dáta (`hasUserRestore`):

- MUSÍ pred zásahom overiť kľúč, integritu, verziu/schémovú kompatibilitu, požadované sekcie, kapacitu a dôsledky nahradenia/zlúčenia. Nepodporovaná migrácia MUSÍ bezpečne zlyhať.
- MUSÍ poskytnúť zrozumiteľný náhľad dopadov a explicitné potvrdenie deštruktívneho nahradenia. Merge sa smie ponúknuť iba s overenými doménovými identitami a konfliktovou politikou.
- MUSÍ používať izolované staging a atomický/transakčný commit alebo ekvivalent; pri prerušení nesmie stratiť jedinú funkčnú kópiu dát. Checkpoint/rollback MUSÍ prežiť až do potvrdenia integrity obnovy.
- MUSÍ identifikovať obnovovaný stav mimo databázy a úmyselne vylúčené Keychain/tajné údaje.
- Pred tvrdením **full-state restore PASS** MUSÍ existovať praktický test na oddelenom zariadení alebo izolovanom runtime, ktorý porovná kritické identity, historické záznamy, relácie, finančné/iné invarianty a stav mimo databázy. Export PASS, import náhľad ani Xcode Unit Test samostatne tento dôkaz nenahrádzajú.
- MUSÍ testovať chybný kľúč, corrupt/truncated archive, prerušenie obnovy, nekompletný snapshot, migráciu, opakovaný cold-start a rollback podľa použitého úložiska.

### STD-SHARE-001 — Recipient content parity and shared-lifecycle truth — MUST

Ak aplikácia podporuje **trvalé zdieľanie obsahu** medzi účtami/zariadeniami (`hasPersistentSharedContent`), vrátane spoločnej skupiny, zdieľanej peňaženky alebo ekvivalentnej entity. Samotná správa prístupu bez zdieľaných záznamov sa naďalej riadi `STD-CLOUD-001/002`, ale **nie** týmto kontraktom:

- MUSÍ oddeliť dôkazy vytvorenia/prijatia pozvánky, členstva a roly, dostupnosti snapshotu a skutočnej **parity obsahu príjemcu**. Invitation PASS NESMIE byť hlásené ako full shared-content PASS.
- Prázdny prvý stav príjemcu NESMIE prepísať dáta vlastníka pri oneskorenom membership/snapshote; treba download/read-first ochranu alebo ekvivalent.
- MUSÍ pokryť následné editácie, konflikt/sync, zrušenie pozvánky/členstva, revoke oprávnení a zachovanie owner dát; potvrdená remote truth a retry podľa `STD-CLOUD-001/002` ostávajú záväzné.
- Pred production shared-content PASS MUSÍ existovať reálny dvojúčtový/dvojzariadeniový test vrátane identít/počtov doručených položiek, následnej zmeny a revokácie.
- Jednorazový prenos karty cez SMS/e-mail/odkaz nie je to isté ako trvalé CloudKit zdieľanie a NESMIE sa uvádzať ako jeho dôkaz.

### STD-UPDATE-001 — Non-blocking, channel-correct, version-scoped update notice — MUST

Ak aplikácia zobrazuje upozornenie na dostupnú aktualizáciu (`hasAppUpdateNotice`):

- MUSÍ používať skutočný distribučný kanál, ID/URL a samostatný cache namespace príslušnej aplikácie (App Store, TestFlight alebo schválený súkromný provider). Súkromná aplikácia NESMIE predstierať App Store aktualizáciu.
- MUSÍ korektne porovnať marketingové verzie a zobraziť release notes správnej aplikácie/lokality/storefrontu.
- MUSÍ odlíšiť `lastAttempt` a `lastSuccessfulCheck`, používať úspešný TTL a primeraný kratší retry/backoff po offline/timeoute/HTTP/JSON chybe. Zlyhanie kontroly sa NESMIE zapisovať ako úspech.
- MUSÍ perzistovať odloženie **konkrétnej verzie** a nevtieravú politiku opakovania. Nová verzia MÔŽE byť ponúknutá nezávisle; rovnaká odmietnutá verzia NESMIE vyrušovať pri každom štarte.
- Kontrola ani upozornenie NESMÚ blokovať štart/odomknutie alebo kritický workflow. Manuálna kontrola v Nastaveniach MÁ ukázať výsledok. Bežná aktualizácia NESMIE aplikáciu zamknúť.
- MUSÍ mať deterministické testy bez update, novej verzie, starého payloadu, sieťovej chyby, odloženia rovnakej/novej verzie a správnej URL. Kritické vynútenie aktualizácie vyžaduje nezávislý overený bezpečnostný mechanizmus.

## 8. Root-title adaptive family clarification

Peer root obrazovky používajú jednu spoločnú root-title family. Výsledná veľkosť title tokenu MUSÍ vychádzať z reálne dostupnej šírky viewport-u alebo kontajnera, nie z názvu konkrétneho zariadenia. Na tom istom viewport-e MUSIA peer root titles používať rovnaký výsledný size token. Adaptácia MÁ preferovať celý názov bez `…` pomocou breakpointov, clamped veľkosti, tightening alebo primeraného scale fallbacku.

Nested/system navigation headers tvoria samostatnú family. Referenčné hodnoty 28 / 30 / 32 pt v `DESIGN_TOKENS.md` sú príklad implementácie, nie cross-app povinné čísla.

## 9. Zdedené 1.8 kontrakty

1.8.0 zostáva stabilnou autoritou pre localization-first architektúru, release-root hygiene, data continuity, Production backend readiness, runtime performance, async stale-callback safety, derived-state ordering, remote truth/reconciliation, corrupt-state recovery, relationship-aware deletion, upgrade-path gate, permission parity, runtime evidence, compact-surface integrity a biometrickú bezpečnostnú semantiku.

### Biometrické odomykanie – záväzná semantika `STD-SECURITY-001`

Ak aplikácia ponúka lokálny zámok a biometriu (Face ID, Touch ID, Optic ID alebo ekvivalent), platí jednotný model IbaJuraj Apps:

- biometria je primárny spôsob odomknutia,
- pri nedostupnosti, lockoute alebo zlyhaní biometrie MUSÍ byť dostupné systémové overenie vlastníka zariadenia pomocou kódu/hesla zariadenia,
- samostatný PIN aplikácie NESMIE byť povinnou podmienkou zapnutia biometrie,
- app PIN MÔŽE existovať iba ako voliteľná doplnková ochrana, ak má produktový význam,
- PIN aplikácie, ak existuje, MUSÍ byť uložený bezpečne (Keychain alebo ekvivalent), nikdy v čitateľnom tvare,
- zámok sa NESMIE znovu aktivovať pri bežnej internej navigácii; viaže sa na skutočný lifecycle prechod aplikácie,
- opakované biometrické dialógy počas už prebiehajúcej autentifikácie sa MUSIA blokovať.

## 10. Normatívny register

### STD-IDENTITY-001 — MUST
### STD-IDENTITY-002 — MUST
### STD-IDENTITY-003 — MUST
### STD-COMPONENT-001 — MUST
### STD-COMPONENT-002 — MUST NOT
### STD-COMPONENT-003 — MUST
### STD-COMPONENT-004 — MUST
### STD-COMPONENT-005 — MUST
### STD-SETTINGS-001 — MUST
### STD-SETTINGS-002 — MUST
### STD-APPEARANCE-001 — MUST
### STD-APPEARANCE-002 — MUST
### STD-APPEARANCE-003 — MUST
### STD-ABOUT-001 — MUST
### STD-ABOUT-002 — MUST
### STD-ABOUT-003 — MUST
### STD-ABOUT-004 — MUST
### STD-ABOUT-005 — MUST
### STD-ABOUT-006 — MUST
### STD-ADAPT-001 — MUST
### STD-ADAPT-002 — MUST
### STD-ADAPT-003 — MUST
### STD-ADAPT-004 — MUST
### STD-ADAPT-005 — MUST
### STD-ADAPT-006 — MUST
### STD-ADAPT-007 — MUST
### STD-ADAPT-008 — MUST
### STD-ADAPT-009 — MUST
### STD-ADAPT-010 — MUST
### STD-ADAPT-011 — MUST NOT
### STD-ADAPT-012 — MUST
### STD-NAV-001 — MUST
### STD-NAV-002 — MUST
### STD-NAV-003 — MUST
### STD-NAV-004 — MUST
### STD-NAV-005 — MUST
### STD-NAV-006 — MUST
### STD-NAV-007 — MUST
### STD-NAV-008 — MUST
### STD-NAV-009 — MUST
### STD-NESTED-NAV-001 — MUST
### STD-NESTED-NAV-002 — MUST
### STD-LOC-001 — MUST
### STD-LOC-002 — MUST
### STD-A11Y-001 — MUST
### STD-A11Y-002 — MUST
### STD-A11Y-003 — MUST
### STD-FORM-001 — MUST
### STD-FORM-002 — MUST
### STD-FORM-003 — MUST
### STD-FORM-004 — MUST
### STD-DATA-001 — MUST
### STD-DATA-002 — MUST
### STD-DATA-003 — MUST
### STD-DATA-004 — MUST
### STD-AUTH-SOURCE-001 — Authoritative functional source is available offline and externally traceable — MUST
### STD-PRIVACY-001 — MUST
### STD-PRIVACY-002 — MUST
### STD-SECURITY-001 — App lock uses biometrics with system device authentication fallback; app PIN is not a prerequisite — MUST
### STD-DEBUG-001 — MUST
### STD-DEBUG-002 — MUST
### STD-AI-001 — Grounded & verified AI assistance — MUST
### STD-AI-002 — User transparency, fallback & feedback — MUST
### STD-AI-003 — Advisory, explainable and read-only-by-default AI — MUST
### STD-AI-004 — Privacy, data minimization & secret handling — MUST
### STD-AI-005 — Provider, runtime & graceful fallback — MUST
### STD-AI-006 — Untrusted input/output, evaluation & rollback — MUST
### STD-AI-007 — Controlled adaptation, learning memory & human reset — MUST
### STD-CONF-001 — MUST
### STD-CONF-002 — MUST
### STD-CONF-003 — MUST
### STD-CONF-004 — MUST
### STD-CONF-005 — MUST
### STD-CONF-006 — MUST
### STD-RELEASE-001 — MUST
### STD-RELEASE-002 — MUST
### STD-RELEASE-003 — MUST
### STD-RELEASE-004 — MUST
### STD-ADAPT-013 — MUST
### STD-ADAPT-014 — MUST
### STD-ADAPT-015 — MUST
### STD-VIEWPORT-001 — MUST
### STD-VIEWPORT-002 — MUST
### STD-VIEWPORT-003 — MUST
### STD-VIEWPORT-004 — MUST
### STD-VIEWPORT-005 — MUST
### STD-VIEWPORT-006 — MUST
### STD-VIEWPORT-007 — MUST
### STD-VIEWPORT-008 — MUST
### STD-SCREEN-001 — MUST
### STD-SCREEN-002 — MUST
### STD-SCREEN-003 — MUST
### STD-SCREEN-004 — MUST
### STD-NAV-010 — MUST
### STD-NAV-011 — MUST
### STD-A11Y-004 — MUST
### STD-FORM-005 — MUST
### STD-FORM-006 — MUST
### STD-HEADER-001 — Each screen has one authoritative header owner — MUST
### STD-HEADER-002 — Navigation title is not duplicated by equivalent page or section heading — MUST NOT
### STD-HEADER-003 — Sheet title subtitle and dismissal action form one coherent header hierarchy — MUST
### STD-CHROME-001 — App does not imitate platform-owned system chrome — MUST NOT
### STD-LOC-003 — Localization-ready architecture and stable semantic localization keys — MUST
### STD-LOC-004 — Locale-aware formatting and pluralization — MUST
### STD-LOC-005 — Optional in-app language selector supports Automatic/System mode — SHOULD
Ak aplikácia ponúka vlastný jazykový prepínač (`hasInAppLanguageSelector`), MALA BY obsahovať voľbu Automaticky/Podľa systému. Ak používa iba systémový výber jazyka, pravidlo je N/A a nevyžaduje zbytočné vlastné UI.
### STD-LOC-006 — Language switching does not migrate domain data or change stable raw IDs — MUST
### STD-LOC-007 — Localized search has feature parity across supported runtime languages — MUST
### STD-LOC-008 — Runtime languages are independent from App Store territory availability — MUST
### STD-RELEASE-005 — Current release root is clean and superseded build history is archived — MUST
### STD-RELEASE-006 — Release Candidate Quality Gate cadence — MUST
### STD-RELEASE-007 — Release diff and risk-based coverage — MUST
### STD-BACKUP-001 — Portable backup scope, integrity and secret safety — MUST
### STD-BACKUP-002 — Safe restore preflight, rollback and cross-device proof — MUST
### STD-SHARE-001 — Recipient content parity and shared-lifecycle truth — MUST
### STD-UPDATE-001 — Non-blocking, channel-correct, version-scoped update notice — MUST
### STD-DATA-005 — Single-device Xcode ↔ TestFlight/App Store ↔ Xcode data continuity — MUST
### STD-BACKEND-001 — Production backend schema/index/permission/config is explicitly ready — MUST
### STD-BACKEND-002 — Real TestFlight/Production read/write/sync/share smoke follows app capabilities — MUST
### STD-BACKEND-003 — Server-side fixes and binary fixes are explicitly distinguished — MUST
### STD-PERF-001 — Runtime performance is tested with representative real-volume data — MUST
### STD-ASYNC-001 — Stale async completion cannot overwrite newer state — MUST
### STD-ASYNC-002 — Remote invite/share/access operations do not block interactive UI/MainActor responsiveness — MUST
### STD-DERIVED-001 — Authoritative mutation precedes one coherent derived-state rebuild — MUST
### STD-CLOUD-001 — Remote destructive/access success follows confirmed remote truth — MUST
### STD-CLOUD-002 — Security/access mutations have durable retry or reconciliation — MUST
### STD-DATA-006 — Corrupt persisted state fails safely without destructive empty overwrite — MUST
### STD-DATA-007 — Destructive deletion is relationship-aware — MUST
### STD-DATA-008 — Persisted-data app has production-to-candidate upgrade-path gate — MUST
### STD-TEST-001 — Material deterministic engines require automated regression coverage — MUST
### STD-TEST-002 — Critical user journeys and resilience scenarios — MUST
### STD-UI-001 — Release visual/runtime matrix — MUST
### STD-DIAG-001 — Internal Full App Check — MUST
### STD-DIAG-002 — Structured diagnostic findings and severity — MUST
### STD-PERM-001 — Disabled feature and permission exposure remain in parity — MUST
### STD-EVIDENCE-001 — Runtime evidence is build-scoped and regressions remain traceable — MUST
### STD-EVIDENCE-002 — RC Evidence Bundle and release baseline — MUST
### STD-POSTRELEASE-001 — Production feedback loop — MUST
### STD-COMPACT-001 — Compact surfaces define content priority and destination integrity — SHOULD

## 11. Machine-readable applicability

Candidate 1.9.0 RC4 rozširuje `CONFORMANCE_CATALOG.json` na **138 pravidiel**.

AI capability väzby:
- `hasGeneratedAssistance` → základná AI rodina,
- `hasAIReleaseReview` → AI rodina + Release Check evidence,
- `hasOnDeviceAI` / `hasCloudAI` → provider/runtime a privacy scope,
- `hasAITools` → read-only-by-default + tool allowlist/least-privilege scope,
- `hasAdaptiveAI` / `hasAIPersonalization` → controlled adaptation scope,
- machine-readable `ai.features[]` nesie feature ID, `riskProfile` a `execution` metadata.

Ďalšie capability väzby:
- `hasPostReleaseMonitoring` → `STD-POSTRELEASE-001`,
- `hasPortableBackup` → `STD-BACKUP-001`,
- `hasUserRestore` → `STD-BACKUP-002`,
- `hasPersistentSharedContent` → `STD-SHARE-001` (trvalé zdieľané záznamy); `hasCloudSharingOrAccessControl` zostáva pre cloudové access/reconciliation pravidlá,
- `hasAppUpdateNotice` → `STD-UPDATE-001`.

Nové capability flags sú booleany; neprítomná capability znamená N/A. `hasInAppLanguageSelector` aktivuje `STD-LOC-005` iba pri skutočne implementovanom prepínači. `hasAuthoritativeFunctionalSources` a `hasRemoteInviteShareAccessFlow` sú povinné deklarovateľné polia šablóny. Phase-scoped RC gate sa zapína pomocou `--phase release-candidate`, nie podľa zabudnutého dokumentačného odkazu. Natívny iPad layout už pokrýva `STD-ADAPT-*` a viewport matica.

Ostatné nové RC2 pravidlá sú cross-app release-quality kontrakty. Konkrétny check set je capability-aware: aplikácia netestuje subsystém, ktorý nemá, ale MUSÍ mať RC evidence pre to, čo reálne podporuje.


### RC4 konsolidácia — vykonateľné dôkazy a fázy konformity

- `development`: rýchla statická + cielená kontrola; rozšírený Release Inspector sa nevyžaduje. `release-candidate`: povinný celý Release Candidate Quality Gate. `post-release`: aplikuje sa aj feedback loop pre aplikácie, ktoré ho majú.
- `STD-RELEASE-006`, `STD-DIAG-001/002`, `STD-RELEASE-007`, `STD-TEST-002`, `STD-UI-001`, `STD-EVIDENCE-002` sa vyhodnocujú ako release-candidate pravidlá. Zachovávajú svoje ID a normatívny význam, mení sa len okamih kontroly.
- Pri `unit`, `ui` alebo `runtime` pravidle je `implemented` iba deklarácia. Skutočný PASS vyžaduje zhodný záznam v `executionEvidence.file`, s identitou konkrétneho buildu, zdrojovým revision, výsledkom PASS, vykonávacím časom, runnerom a kontrolným súčtom primárneho výstupu (CI log/report alebo runtime acceptance príloha); pri UI/runtime aj kontext zariadenia/OS. Súbor s odkazom alebo syntetický fixture nie je dôkazom produkčnej zhody.
- Bez reportu je výsledok `PENDING`; pri chybnom manifeste, neplatnom hashi, nesprávnom builde alebo zlyhanom teste je výsledok `FAIL`. `N/A` sa zapisuje iba pri neaplikovateľnom pravidle. ADR výnimka zostáva explicitná a samostatná.
- Pri reálnej adopcii sú autoritatívne CI výsledky a dokumentovaný manuálny test na presnom builde; samotné hlásenie validátora `PASS` znamená formálne overenú stopu, nie nezávislé potvrdenie fyzického správania bez dôveryhodných vykonávacích dôkazov.
- Historicky sa pri konsolidácii RC4 nemenila stabilná autorita `1.8.0` ani počet `138` pravidiel; po oficiálnom vydaní 1.9.0 sa stabilná autorita zmenila na 1.9.0, a PATCH 1.9.1 zachováva všetkých 138 pravidiel.

## 12. Release stav — PATCH 1.9.1 (nepublikované)

`standard-v1.9.0` je **posledné oficiálne publikované vydanie**. Zdrojové metadáta v tejto izolovanej prípravnej vetve sú nastavené na plánovanú aktívnu verziu 1.9.1, aby mohli CI a validátor otestovať presné finálne vydávacie balenie. **Bez výslovného rozhodnutia vlastníka sa tento kandidát nestáva verejnou stabilnou autoritou.** Žiadny nový tag/release nebol vytvorený a pôvodný tag sa nesmie meniť.

`STD-EVIDENCE-001` si zachováva význam aj aplikovateľnosť. Oprava odmieta v reporte *prítomné* vnorené `app.sourceRevision`, ak je iné ako v manifeste aplikácie; neprítomnosť staršieho voliteľného poľa je kompatibilná. Ostatné pravidlá aj ich podmienky zostávajú nezmenené. Dôkazy konkrétnych aplikácií musia byť samostatné a viazané na ich presný build. Aktuálna exekučná stopa opravného nástroja sama osebe nie je potvrdením vykonania fyzického testu.

**Podmienky budúceho vydania:** kompletný hash manifest, 49 regresných testov, samostatný presný zdrojový/dôkazový audit, schválenie vlastníkmi a post-merge CI, až potom anotovaný `standard-v1.9.1` a GitHub Release. Prekladové/komunikačné a konsolidačné pravidlá zostávajú mimo tohto PATCH vydania.

## Scope coordination — 29 November 2026 (informative, not a new RC4 rule)

`IJAS-0034-release-communication-and-store-metadata.md` from merged main PR #14 is **accepted as a future proposal**, with `STD-RELEASE-COMMS-001` deferred to the next minor version after 1.9.0. No release-communications rule has been added to the 138-rule RC4 machine-readable catalog. The unrelated invite responsiveness proposal is now `IJAS-0042`; the existing `STD-ASYNC-002` contract remains unchanged. Historical context: 1.8.0 remained public authority until 1.9.0 was published on 30 November 2026; as of this 1.9.1 draft, 1.9.0 is the latest public authority.
