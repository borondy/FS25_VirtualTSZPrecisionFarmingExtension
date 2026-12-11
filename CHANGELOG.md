# Changelog

Newest first. Version numbers follow `modDesc.xml`.

## 1.1.0.0 (2026-12-11)

- Fixed: the mod's fertilizers (and COMPOST in manure spreaders) disappeared from planter, seeder and spreader tanks after reloading a savegame. The tanks now accept the products before the saved fill levels are restored.
- Magyarul: Javítva: a mod műtrágyái (és a COMPOST a szervestrágyaszórókban) eltűntek az ültető-, vetőgép- és szórótartályokból a mentés újratöltése után. A tartályok mostantól a mentett töltöttség visszaállítása előtt fogadják el a termékeket.
- Changed: SOIL, COMPOST and SEPARATED_MANURE are accepted by tanks and spray types of every sprayer that handles manure (each only if the savegame defines it).
- Magyarul: Változás: a SOIL-t, a COMPOST-ot és a SEPARATED_MANURE-t minden trágyát kezelő szóró tartálya és szórástípusa elfogadja (mindegyiket csak akkor, ha a mentés definiálja).
- Fixed: the "Limited by nitrogen" note on the HUD now also shows while the implement is turned on, not only when it is off.
- Magyarul: Javítva: a HUD „Nitrogén korlátozza” üzenete mostantól akkor is megjelenik, ha a munkagép be van kapcsolva, nem csak kikapcsolva.
- Added: Czech language (UI texts, help pages, mod title and description, product names).
- Magyarul: Új: cseh nyelv (felület, súgóoldalak, mod cím és leírás, terméknevek).
- Changed: `FS25_0_TRPFConfigurator` (TR) is no longer required. Without it the mod registers its own spray types (`xml/sprayTypes.xml`) and its own nitrogen application rates for the products. If TR is installed, the mod works alongside it. The map size follows the Precision Farming soil map (1024 or 2048; 2048 only when TR or the map provides it).
- Magyarul: Változás: a `FS25_0_TRPFConfigurator` (TR) már nem kötelező. Nélküle a mod saját szórástípusokat (`xml/sprayTypes.xml`) és saját nitrogén-kijuttatási mennyiségeket regisztrál a termékekhez. Ha a TR telepítve van, a mod együttműködik vele. A térképméret a Precision Farming talajtérképét követi (1024 vagy 2048; a 2048-hoz a TR vagy a térkép biztosítása kell).

## 1.0.4.0 (2026-12-10)

- Fixed: spreaders whose spray types are limited to listed fill types (for example the AS2100 from the Highlands Fishing Pack, `fillTypes="fertilizer unknown"`) accepted the mod's solid fertilizers in the tank but did not spread them. The mod's solid products are now added to every spray type that lists `FERTILIZER`, as the liquids already were for `LIQUIDFERTILIZER`.
- Magyarul: Javítva: a megadott terméktípusokra korlátozott szóró permetezési típusú gépek (például a Highlands Fishing Pack AS2100-asa, `fillTypes="fertilizer unknown"`) a mod szilárd műtrágyáit betöltötték a tartályba, de nem szórták ki. A mod szilárd termékei mostantól minden olyan szórástípushoz hozzáadódnak, amely a `FERTILIZER`-t felsorolja, ahogy a folyékonyak eddig is a `LIQUIDFERTILIZER`-hez.
- Fix: SOIL (beet tare) can be spread by every spreader that spreads manure. Spreaders with a bulk tank (e.g. Fliegl ASW 381) could be filled with SOIL but did not spread it, because their manure spray type did not list SOIL. The mod now adds SOIL, COMPOST and SEPARATED_MANURE to every spray type that lists MANURE (each only if the savegame defines it).
- Magyarul: Javítás: a SOIL (répa melletti föld) minden olyan szóróval szórható, amely trágyát szór. Az ömlesztett tartályos szórók (pl. Fliegl ASW 381) tölthetők voltak SOIL-lal, de nem szórták, mert a trágya szórástípusuk nem sorolta fel. A mod most minden MANURE-t felsoroló szórástípushoz hozzáadja a SOIL-t, a COMPOST-ot és a SEPARATED_MANURE-t (mindegyiket csak akkor, ha a mentés definiálja).

## 1.0.3.0 (2026-12-04)

- Added optional compatibility with [MiniMap+](https://www.farming-simulator.com/mod.php?mod_id=362556&title=fs2025) (FS25_minimapPlus). The P2O5, K2O and OM maps join its overlay cycle (`Alt + 9` / `Ctrl + 9`), after the Precision Farming pages. While MiniMap+ is active, the mod's own minimap layer switching is disabled and MiniMap+ controls the layers. Without MiniMap+ nothing changes: the layer follows the product in the sprayer tank, and `Left Alt + .` switches it as before.
- Magyarul: Új, opcionális kompatibilitás a [MiniMap+](https://www.farming-simulator.com/mod.php?mod_id=362556&title=fs2025) (FS25_minimapPlus) moddal. A P2O5, K2O és OM térképek bekerülnek az overlay-körbe (`Alt + 9` / `Ctrl + 9`), a Precision Farming oldalak után. Amíg a MiniMap+ aktív, a mod saját minitérkép-réteg váltása ki van kapcsolva, és a rétegeket a MiniMap+ kezeli. MiniMap+ nélkül minden marad a régi: a réteg követi a permetezőtartályban lévő terméket, és a `Bal Alt + .` billentyűvel váltható, mint eddig.

## 1.0.2.1 (2026-12-02)

Translation update.

- New languages: French and German (UI texts, mod title and description, product names). Polish (thanks to grzesiek2202) was added in 1.0.1.1.

## 1.0.2.0 (2026-12-02)

- Compatibility for separated manure (`SEPARATED_MANURE`) and compost (`COMPOST`) from other mods or maps: when such a fill type exists, spreading it now changes the maps per 1000 l: separated manure P 1.5, K 2.0, OM 0.00084; compost P 2.3, K 4.9, OM 0.0022 (estimates). The mod adds no product itself; without such a fill type nothing changes.
- Help page "Fertilizer content" lists separated manure and compost when the map has them.
- Wiki: new page "Nutrient content of every product" with N, P₂O₅, K₂O, OM and spreader type for all fertilisers, manures, compost, soil and lime (English and Hungarian).

## 1.0.1.0 (2026-11-26)

- SOIL (beet tare from the sugar mill, defined in the Szalók map): P 3.0, K 6.0 and OM 0.00022 per 1000 l (real-world estimate 1.5 / 3.0; P and K doubled for gameplay balance, like OM), OM minimap while spreading. The application rate is set by Precision Farming. Rows are ignored on maps without SOIL.
## 1.0.0.1 (2026-11-20)

Fix update.

- Fix: automatic P/K rate no longer overdoses off the field. With no data under the sprayer (off the field, soil not sampled) the machine now spreads nothing; before, nitrogen-free products used the manual rate (230 l/ha seen) and products with N used PF's rate, which climbed to about 950 l/ha.
- HUD: the first line starts with the auto base nutrient (`AUTO K | NPK (8-24-24): 60 l/ha`); with no data it says `no data, no spray`.

## 1.0.0 (2026-11-19)

First stable release.

- Phosphorus (P₂O₅), potassium (K₂O) and organic matter (OM) value maps for the Szalók map, 11 fertiliser products.
- P and K maps are relative: the map shows the soil state, the field info shows the crop need.
- Baled straw removes the OM that chopped straw would have added.
- Fertilising cultivators apply P/K/OM; locked against the ground spray type.
- Short map selector names, yield % in the P/K/OM legend rows.
- Fertilizing sowing machines (seeders with a fertiliser tank) support the mod's sprayer functions: P/K/OM go into the maps while sowing, the HUD shows l/ha and N / P2O5 / K2O kg/ha, manual and automatic rate work as on sprayers. Not tested in game yet.
- Own `VTSZ_RATE_*` key bindings for the application rate.
- Nutrient dose per ha stays correct with Manual Section Control; `vtszIsRateControlled` exposed for optional Manual Section Control support.
- Performance: shared field info lookups, precomputed spray noise ranges, per-tick width cache.
- Admin console commands work from a multiplayer client.
- Documentation: full player wiki in English and Hungarian.

---

## 1.0.3.0 (2026-12-04) – magyar

- Opcionális MiniMap+ (FS25_minimapPlus) támogatás: a P2O5, K2O és OM térképek bekerülnek az overlay-körbe (`Alt + 9` / `Ctrl + 9`), a Precision Farming oldalak után. A MiniMap+ nem kötelező, a fájljait nem módosítjuk; nélküle nem történik semmi. Játékban még nem próbáltuk.

## 1.0.2.1 (2026-12-02) – magyar

Fordítási frissítés.

- Új nyelvek: francia és német (felület, mod cím és leírás, terméknevek). A lengyel (köszönet grzesiek2202-nek) az 1.0.1.1-ben került be.

## 1.0.2.0 (2026-12-02) – magyar

- Kompatibilitás a szeparált trágyával (`SEPARATED_MANURE`) és a komposzttal (`COMPOST`) más modokból vagy térképekről: ha van ilyen fill type, szóráskor a térképek 1000 literenként változnak: szeparált trágya P 1,5, K 2,0, OM 0,00084; komposzt P 2,3, K 4,9, OM 0,0022 (becslések). A mod maga nem ad hozzá terméket; ilyen fill type nélkül semmi sem változik.
- A „Fertilizer content” súgóoldal listázza a szeparált trágyát és a komposztot, ha a térképen van.
- Wiki: új oldal „Minden termék tápanyagtartalma” az összes műtrágya, trágya, komposzt, föld és mész N, P₂O₅, K₂O, OM értékével és szóró típusával (angolul és magyarul).

## 1.0.1 (2026-11-26) – magyar

- SOIL (a cukorgyár répa melletti földje, a Szalók térkép definiálja): P 3,0, K 6,0 és OM 0,00022 1000 literenként (valós becslés 1,5 / 3,0; a P és K a játékegyensúly miatt duplázva, mint az OM), szóráskor OM minitérkép. A kijuttatási mennyiséget a Precision Farming állítja. SOIL nélküli térképen a sorok figyelmen kívül maradnak.
## 1.0.0.1 (2026-11-20) – magyar

Javító frissítés.

- Javítás: az automatikus P/K mennyiség már nem adagol túl a táblán kívül. Ha nincs adat a permetező alatt (táblán kívül, nem mintázott talaj), a gép nem szór; korábban a nitrogénmentes termékek a kézi mennyiséget használták (230 l/ha látszott), az N-es termékek pedig a PF mennyiségét, ami kb. 950 l/ha-ig nőtt.
- HUD: az első sor az automata alap tápanyagával kezdődik (`AUTO K | NPK (8-24-24): 60 l/ha`); adat hiányában „nincs adat, nem szór”.

## 1.0.0 (2026-11-19) – magyar

Első stabil kiadás.

- Foszfor (P₂O₅), kálium (K₂O) és szerves anyag (OM) értéktérképek a Szalók térképhez, 11 műtrágyatermék.
- A P és K térkép relatív: a térkép a talaj állapotát mutatja, a mezőinfó a növény igényét.
- A bálázott szalma elviszi az OM-et, amit az aprított szalma hozzáadna.
- A műtrágyázó kultivátorok is kijuttatják a P/K/OM-et; a talaj spray típusához zárva.
- Rövid térképválasztó nevek, hozam % a P/K/OM jelmagyarázat soraiban.
- A műtrágyázó vetőgépek (műtrágyatartályos vetőgépek) is támogatják a mod permetező funkcióit: vetés közben a P/K/OM bekerül a térképekbe, a HUD l/ha és N / P2O5 / K2O kg/ha értéket mutat, a kézi és az automatikus mennyiség úgy működik, mint a permetezőknél. Játékban még nem tesztelt.
- Saját `VTSZ_RATE_*` billentyűk a kijuttatási mennyiséghez.
- A tápanyag adag hektáronként helyes marad Manual Section Control mellett; a `vtszIsRateControlled` elérhető az opcionális Manual Section Control támogatáshoz.
- Teljesítmény: közös mezőinfó lekérdezések, előre számolt szórási zaj tartományok, tickenkénti szélesség gyorsítótár.
- Az admin konzolparancsok multiplayer kliensről is működnek.
- Dokumentáció: teljes játékos wiki angolul és magyarul.
