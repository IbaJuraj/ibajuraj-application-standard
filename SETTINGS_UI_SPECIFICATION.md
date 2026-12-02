# IbaJuraj Settings UI 1.0 — schválený referenčný profil

**Rozhodnutie vlastníka:** 2.12.2026. **Stav:** schválená architektúra portfólia, implementácia pilotu Kalkulačka 1.15.0 B66 R16 — SOURCE PASS; vlastník potvrdil Xcode Build/Test, vizuálne posúdenie 12 screenshotov (SK/tmavý), praktická funkčnosť predbežne potvrdená; presný R16 xcresult a úplná matica PENDING. R17 je dokončovacia revízia, natívne PENDING. Normatívna integrácia do budúcej verzie Application Standard je samostatný návrh; publikovaný 1.9.0 a PATCH PR #18 (1.9.1) zostávajú nezmenené. Referencia dopĺňa centrálny audit 100 úloh, nenahrádza jeho nálezy ani aktuálne projektové handoffy.

## 1. Hlavná navigácia

Poradie neprázdnych podporovaných skupín (stabilné semantic ID; názov môže byť produktovo špecifický iba pri funkciách aplikácie):

| # | Skupina | Poradie spoločných položiek |
|---|---|---|
| 1 | Aplikácia (`application`) | Jazyk → Vzhľad → Haptická odozva |
| 2 | Funkcie aplikácie (`features`) | Produktová navigácia podľa schváleného kontraktu |
| 3 | Účet a zdieľanie (`accountSharing`) | Môj profil → Osoby a firmy → Zdieľané skupiny/obsah → Pozvánky |
| 4 | Údaje a zabezpečenie (`dataSecurity`) | Zabezpečenie → Synchronizácia cez iCloud → Zálohy a obnova → Archív; ochrana súkromia podľa skutočnej funkcionality |
| 5 | Správa údajov (`dataManagement`) | Import údajov → Export údajov → Kontrola údajov → Výkazy a reporty |
| 6 | Aktualizácie (`updates`) | Aktualizácie aplikácie → Aktualizácie obsahu (samostatné operácie) |
| 7 | Pomoc a informácie (`helpInformation`) | Ako používať aplikáciu → Novinky → Kontakt → O aplikácii |

Vynechať nepodporované položky a celé prázdne sekcie. Nevytvárať fiktívne funkcie. Správa údajov môže byť pri malom rozsahu v Údajoch a zabezpečení, so zachovaním logickej väzby. Vývojárske nástroje nepatria do bežného produkčného menu; roly, povolenia a release brány zachovať. Pri presune akcie zachovať jeden autoritatívny cieľ, nie duplicitný stav alebo implementáciu.

### Vzhľad — samostatné podmenu

1. Režim zobrazenia: Automaticky / Svetlý / Tmavý; adaptívny natívny picker, aktuálna hodnota v rodičovskom riadku.
2. Prispôsobenie: Farebná téma → Farba tlačidiel → Ikona aplikácie; iba podporované možnosti.
3. Obnoviť predvolený vzhľad — samostatná akcia na konci, potvrdenie, jasný rozsah, bez resetu ostatných preferencií alebo používateľských údajov. Ikona sa uloží až po úspechu OS. Ak OS poskytuje potvrdený výber, zjednotiť stav pri otvorení aplikácie a príslušných podmenu bez automatickej požiadavky na zmenu ikony; neznámy stav neprepisovať. O aplikácii a výber ikony používajú zhodný aktuálny potvrdený stav.

Zmena režimu/témy živá a perzistentná, bez vynúteného návratu či rekonštrukcie identity navigačnej obrazovky. Zachovať svetlý/tmavý kontrast, výber odlíšiť aj bez farby. Pri úplne jednoduchej aplikácii zostáva Vzhľad samostatným podmenu aj s jedinou podporovanou voľbou režimu. macOS má natívnu platformovú adaptáciu, nie kópiu mobilného layoutu.

### Kalkulačka — pilot R16

Aplikácia: Jazyk, Vzhľad, Haptická odozva. Kalkulačka: Úvodná obrazovka, Prispôsobiť klávesnicu, Mena, Rýchle zľavy. Aktualizácie: Aktualizácie aplikácie. Pomoc a informácie: Novinky, Kontakt, O aplikácii. **11 riadkov, 4 skupiny.** R17 zachováva poradie, súhrn rýchlych zliav formátuje podľa aktuálneho jazyka (napr. 6 hodnôt). História zostáva v kalkulačke. Voice UI zostáva skryté.

## 2. Vizuálny kontrakt a identifikátory

Referenčné metriky z R16 `SettingsComponents.swift`: bočné odsadenie 20 pt, vnútorné 16 pt, medzi skupinami 24 pt, rohy karty 22 pt, ikona 36 × 36 pt/rohy 10 pt, symbol 17 pt semibold, min. výška riadka 56 pt (nie fixná), separátor od 64 pt, vnútorné vertikálne odsadenie 10 pt. Dotyková plocha aspoň 44 × 44 pt. Typografia `.headline`/`.subheadline`, fallback pod názov pri nedostatku šírky. Sú to referencie, nie výnimka z Dynamic Type, Reduce Transparency, VoiceOver, kontrastu, lokalizácie a adaptivity.

| Rola | SF Symbol | Semantic/test ID |
|---|---|---|
| Jazyk | globe | `ij.settings.language.row` |
| Vzhľad | circle.lefthalf.filled | `ij.settings.appearance.row` |
| Stránka Vzhľad | — | `ij.settings.appearance.page` |
| Režim | — | `ij.appearance.mode.control` |
| Téma | paintpalette | `ij.settings.theme.row`, `ij.appearance.theme.list` |
| Farba tlačidiel | paintbrush | `ij.settings.buttonColor.row` |
| Ikona | app | `ij.settings.icon.row` |
| Haptika | waveform.path | `ij.settings.haptics.toggle` |
| Reset vzhľadu | arrow.counterclockwise | `ij.appearance.reset` |
| Aktualizácie | arrow.clockwise | `ij.settings.update.row`, `ij.settings.update.page`, `ij.settings.update.check` |
| Novinky | megaphone | `ij.settings.news.row` |
| Kontakt | bubble.left.and.bubble.right | `ij.settings.contact.row` |
| O aplikácii | info.circle | `ij.settings.about.row` |
| Kontakt z About | bubble.left.and.bubble.right | `ij.about.contact.row` |

Ďalšie ikony z registra v `IBAJURAJ_SETTINGS_UI_1.0_AUDIT_A_PLAN.md`. Overiť SF Symbols podľa minimálneho OS. Celý riadok klikateľný; externý odkaz má externý symbol, interný chevron, stavový údaj nemá falošný chevron. Neutrálna hodnota, akčný tint, success/warning/danger len podľa významu. Jedna autoritatívna hlavička; nadpis sekcie odlišný od názvu obrazovky.

## 3. Spoločné podmenu

- O aplikácii: identita aplikácie, skutočné runtime marketingVersion/build, skutočne adoptovaný Standard, IbaJuraj Apps, web, App Store ak relevantný, ochrana súkromia, Kontakt (ten istý cieľ ako v hlavnom menu). Neprezentovať interné R alebo draft ako vydaný Standard. O aplikácii je posledný bežný riadok hlavného menu.
- Kontakt: jednotný kontaktný formulár a komunita na Telegrame iba tam, kde existujú; Novinky sú samostatný informačný kanál pred Kontaktom. Nezdvojovať implementáciu ani odosielať citlivé údaje bez vedomia.
- Aktualizácie: samostatná skupina len pri podporovanom distribučnom mechanizme, stránka „Aktualizácie aplikácie“ a sekcia „Stav kontroly“. Skutočná nainštalovaná/dostupná verzia, posledný pokus a posledný úspech, manuálna kontrola, automatická kontrola s vypnutím, neblokujúce oznámenie a odloženie konkrétnej verzie. Referenčné TTL 24 h, retry po chybe 1 h pri ďalšom otvorení; správny kanál/storefront a izolovaný cache namespace. Chyba nie je úspech, nesmie sa ponúknuť downgrade, nepoužívať falošný App Store v súkromnom projekte. Ostatné obsahové aktualizácie oddeliť.
- Zabezpečenie, iCloud, zálohy, zdieľanie a správa údajov: podľa centrálneho auditu a existujúcich bezpečnostných kontraktov; nemenia sa kľúče, roly ani oprávnenia redizajnom.

## 4. Mapovanie na existujúce pravidlá (návrh budúcej normatívnej revízie)

| Pravidlo | Navrhovaná konkretizácia / dôkaz |
|---|---|
| STD-SETTINGS-001 | Kontrola relatívneho poradia skupín a spoločných riadkov, bez prázdnych sekcií, všetky routy dostupné |
| STD-SETTINGS-002 | Samostatný Vzhľad, poradie podporovaných položiek, reset v kontexte a navigačný návrat |
| STD-COMPONENT-001/003/004/005 | Spoločná sémantika riadkov, registre ID, geometria, stav a výber; prípadná adaptívna odchýlka zdokumentovaná |
| STD-APPEARANCE-001/002/003 | Živá zmena, persistencia, bez zrušenia navigácie, bezpečný reset |
| STD-HEADER-002 | Jeden názov obrazovky, odlišný názov skupiny |
| STD-ABOUT-001 až 006 | About posledný, identita, web/privacy/support; Contact zdieľa cieľ |
| STD-UPDATE-001 | Manuálna/automatická kontrola podľa kanála, stavy a verzované odloženie; policy aj runtime evidence |
| STD-UI-001 | UI/runtime matica pre nový profil, svetlý/tmavý, menší/veľký viewport, prístupnosť a lokalizácia |

Zachovať presne 138 ID, pôvodnú aplikovateľnosť, modality dôkazov a bezpečnostné/release brány. Nedefinovať nový univerzálny MUST pre nepodporované funkcie. Zmeny vyžadujú samostatnú riadenú normatívnu revíziu, nie prepis immutable tagu 1.9.0 ani rozšírenie PATCH 1.9.1 potichu.

## 5. Akceptácia

- Staticky skontrolovať ordered semantic IDs, relatívne poradie po vynechaní nepodporovaných funkcií, jedinú routu a deklarácie schopností. Pilotový skript `Scripts/validate_r16_settings.py` preveruje 28 kontrol. Statika ≠ runtime.
- Natívne Xcode Build/Test, presný `.xcresult`, source fingerprint. R15 101/101 je historický dôkaz; R16 Build/Test potvrdil vlastník, R17 potrebuje vlastný beh a presný artefakt.
- Otvoriť každú položku, späť/swipe-back, zmena režimu/témy z podmenu bez popu, cancel/reset a reštart, potvrdiť zachovanie preferencií a údajov. Overiť About → Kontakt a funkčné Aktualizácie/Novinky.
- Light/Dark/Auto, malé/veľké displeje, iPad kompatibilita podľa aplikácie, Dynamic Type, VoiceOver, Reduce Transparency a dlhé preklady. Zaznamenať konkrétne testy a SHA primary artifacts; žiadny falošný PASS.
- Prenos do ostatných projektov pri ich najbližšej bezpečnej revízii; najprv inventúra vlastného presného zdroja a capability map. Peňaženka: samostatne opraviť nefunkčnú kontrolu aktualizácie. TradeBook/Developer: vlastný distribučný kanál, zachovať HOLD na cloud/backup/bezpečnostných bránach.
