# Changelog

Newest first. Version numbers follow `modDesc.xml`.

## 1.1.0.1 (2026-12-11)

- Fixed: the N value on the sprayer HUD was wrong for slurry (LIQUIDMANURE). With a Manure Sensor, Precision Farming follows the real N content of the slurry (2.5 to 4.5 kgN/m³ seen) and adjusts the application rate to fill the N gap exactly, but the mod HUD used a fixed content and disagreed with the Precision Farming "Application Rate" line (for example 64 kg instead of 40 kg at 16.0 m³/ha). The HUD now uses the same N per liter as Precision Farming. P2O5 and K2O are unchanged.
- Fixed: the slurry N on the HUD was also about 11% too low because the fill type density was applied; Precision Farming's slurry formula uses kg N per liter without density.
- Added: with `vtszNutrientDebug on`, the spray log line also shows the Precision Farming auto mode target and actual N state and the N per ha it applies.

## 1.1.0.0 (2026-12-11)

- Fixed: the mod's fertilizers (and COMPOST in manure spreaders) disappeared from planter, seeder and spreader tanks after reloading a savegame. The tanks now accept the products before the saved fill levels are restored.
- Changed: SOIL, COMPOST and SEPARATED_MANURE are accepted by tanks and spray types of every sprayer that handles manure (each only if the savegame defines it).
- Fixed: the "Limited by nitrogen" note on the HUD now also shows while the implement is turned on, not only when it is off.
- Added: Czech language (UI texts, help pages, mod title and description, product names).
- Changed: `FS25_0_TRPFConfigurator` (TR) is no longer required. Without it the mod registers its own spray types (`xml/sprayTypes.xml`) and its own nitrogen application rates for the products. If TR is installed, the mod works alongside it. The map size follows the Precision Farming soil map (1024 or 2048; 2048 only when TR or the map provides it).

## 1.0.4.0 (2026-12-10)

- Fixed: spreaders whose spray types are limited to listed fill types (for example the AS2100 from the Highlands Fishing Pack, `fillTypes="fertilizer unknown"`) accepted the mod's solid fertilizers in the tank but did not spread them. The mod's solid products are now added to every spray type that lists `FERTILIZER`, as the liquids already were for `LIQUIDFERTILIZER`.
- Fix: SOIL (beet tare) can be spread by every spreader that spreads manure. Spreaders with a bulk tank (e.g. Fliegl ASW 381) could be filled with SOIL but did not spread it, because their manure spray type did not list SOIL. The mod now adds SOIL, COMPOST and SEPARATED_MANURE to every spray type that lists MANURE (each only if the savegame defines it).

## 1.0.3.0 (2026-12-04)

- Added optional compatibility with [MiniMap+](https://www.farming-simulator.com/mod.php?mod_id=362556&title=fs2025) (FS25_minimapPlus). The P2O5, K2O and OM maps join its overlay cycle (`Alt + 9` / `Ctrl + 9`), after the Precision Farming pages. While MiniMap+ is active, the mod's own minimap layer switching is disabled and MiniMap+ controls the layers. Without MiniMap+ nothing changes: the layer follows the product in the sprayer tank, and `Left Alt + .` switches it as before.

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
