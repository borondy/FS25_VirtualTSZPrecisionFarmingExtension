🇬🇧 [English version](EN-12-Nutrient-Summary)

> [!WARNING]
> **Fejlesztés alatt (v0.1).** Változások történhetnek, és a mentésedben a tápanyagtérképek alaphelyzetbe állhatnak. Mindig legyen biztonsági másolatod a mentésedről.

# Minden termék tápanyagtartalma

**Egy táblázat: mit visz a talajba 1000 liter trágya, műtrágya, komposzt vagy föld, és melyik géppel szórható.**

- Minden érték **1000 liter termékre** vonatkozik (kg az N, P₂O₅, K₂O esetén; %-pont az OM-nél).
- Szorozd a kijuttatási mennyiséggel: 1000 l/ha a táblázat értékeit adja hektáronként, 25 000 l/ha ennek 25-szörösét.
- Az N a Precision Farming nitrogéntérképére kerül. A P₂O₅, K₂O és OM a mod térképeire.
- Részletek és források: [Termékek és kijuttatás](HU-05-Termekek-es-kijuttatas), [Szerves anyag](HU-04-Szerves-anyag), [Források](HU-11-Forrasok).

## Műtrágyák (bolti termékek)

| Név | N kg | P₂O₅ kg | K₂O kg | OM (%-pont) | Szóró |
|---|--:|--:|--:|--:|---|
| Pétisó 27 (27-0-0) | 270 | – | – | – | Műtrágyaszóró |
| Karbamid (46-0-0) | 345 | – | – | – | Műtrágyaszóró |
| MAP (11-52-0) | 105,6 | 499,2 | – | – | Műtrágyaszóró |
| Tripleszuperfoszfát (0-46-0) | – | 506 | – | – | Műtrágyaszóró |
| Szuperfoszfát (0-18-0) | – | 189 | – | – | Műtrágyaszóró |
| Kálisó 60 (0-0-60) | – | – | 660 | – | Műtrágyaszóró |
| Patentkali (0-0-30) | – | – | 357 | – | Műtrágyaszóró |
| NPK (15-15-15) | 157,5 | 157,5 | 157,5 | – | Műtrágyaszóró |
| NPK (8-24-24) | 84 | 252 | 252 | – | Műtrágyaszóró |
| Nitrosol UAN (30-0-0) | 382,5 | – | – | – | Permetező |
| Élesztővinasz | 22,7 | 3,78 | 37,8 | +0,0028 | Permetező |

## Trágya, hígtrágya, fermentált, komposzt, föld

| Név | N kg | P₂O₅ kg | K₂O kg | OM (%-pont) | Szóró |
|---|--:|--:|--:|--:|---|
| Trágya | 7 | 1,75 | 4,2 | +0,0008 | Trágyaszóró |
| Hígtrágya | 4 | 1,7 | 5,0 | +0,00034 | Hígtrágyaszóró (tartálykocsi) |
| Fermentált | 5,5 | 3,0 | 5,0 | +0,00038 | Hígtrágyaszóró (tartálykocsi) |
| Szeparált trágya (a hígtrágya szilárd fázisa) * | a terméket adó mod állítja | 1,5 | 2,0 | +0,00084 | Trágyaszóró (a terméket adó mod állítja) |
| Komposzt * | a terméket adó mod állítja | 2,3 | 4,9 | +0,0022 | Trágyaszóró (a terméket adó mod állítja) |
| Föld (répa melletti föld, Szalók térkép) | kb. 0,76 t-nként | 3,0 | 6,0 | +0,00022 | A Szalók térkép állítja |

\* Kompatibilitási bejegyzés: a mod nem ad hozzá terméket. Az értékek csak akkor érvényesek, ha másik mod vagy térkép `SEPARATED_MANURE` vagy `COMPOST` nevű fill type-ot ad. Az N-értéket, a permetezési típust és így a gépet az a mod vagy térkép adja.

## Alapjáték termékei és mész

| Név | N kg | P₂O₅ kg | K₂O kg | OM (%-pont) | Szóró |
|---|--:|--:|--:|--:|---|
| Alapjáték szilárd műtrágyája | a Precision Farming állítja | 120 csak bekapcsolt `baseFertilizer` mellett, egyébként – | 120 csak bekapcsolt `baseFertilizer` mellett, egyébként – | – | Műtrágyaszóró |
| Alapjáték folyékony műtrágyája | a Precision Farming állítja | – | – | – | Permetező |
| Carbolime (cukorgyári mésziszap, Szalók térkép) | – | 18 | 1,2 | +0,00036 | Mészszóró |

## Hogyan olvasd az OM oszlopot

- Az OM-értékek a **valós** nyereséget adják 1000 l-enként hektáronként. A játékban a mod 6-tal szorozza (`timeScale` a VirtualTSZ szerveren). Lásd [Szerves anyag](HU-04-Szerves-anyag).
- A trágya, hígtrágya, fermentált, komposzt, föld, carbolime és vinasz OM-, P- és K-értékei **becslések** (források: [Források](HU-11-Forrasok)). A bolti műtrágyák értéke a címkén lévő százalékból, a sűrűségből és az 1000 l-ből következik.
- A szóró típusa a termék permetezési típusából jön: minden bolti szilárd termék műtrágya típusú, a két folyékonyhoz permetező kell.

## Lásd még

- [Termékek és kijuttatás](HU-05-Termekek-es-kijuttatas): árak, mennyiségek, automata mennyiség
- [Foszfor](HU-02-Foszfor) és [Kálium](HU-03-Kalium)
- [Szerves anyag](HU-04-Szerves-anyag)
- [Források](HU-11-Forrasok)
