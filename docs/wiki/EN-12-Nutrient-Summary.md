🇭🇺 [Magyar változat](HU-12-Tapanyag-osszesito)

> [!WARNING]
> **In development (v0.1).** Things may change, and the nutrient maps in your save may reset. Always keep a backup of your savegame.

# Nutrient content of every product

**One table: what each fertiliser, manure, compost and soil puts into the ground per 1000 litres, and which machine spreads it.**

- All values are **per 1000 litres of product** (kg for N, P₂O₅, K₂O; percentage points for OM).
- Multiply by the rate: 1000 l/ha gives the numbers in the table per hectare, 25 000 l/ha gives 25 times as much.
- N goes onto Precision Farming's nitrogen map. P₂O₅, K₂O and OM go onto the mod's maps.
- Details and sources: [Products and application](EN-05-Products-and-Application), [Organic matter](EN-04-Organic-Matter), [Sources](EN-11-Sources).

## Mineral and liquid fertilisers (shop products)

| Name | N kg | P₂O₅ kg | K₂O kg | OM (percentage points) | Spreader |
|---|--:|--:|--:|--:|---|
| CAN 27 (27-0-0; Pétisó 27 in Hungarian) | 270 | – | – | – | Fertiliser spreader |
| Urea (46-0-0) | 345 | – | – | – | Fertiliser spreader |
| MAP (11-52-0) | 105.6 | 499.2 | – | – | Fertiliser spreader |
| Triple superphosphate (0-46-0) | – | 506 | – | – | Fertiliser spreader |
| Single superphosphate (0-18-0) | – | 189 | – | – | Fertiliser spreader |
| Potassium chloride 60 MOP (0-0-60; Kálisó 60) | – | – | 660 | – | Fertiliser spreader |
| Patentkali (0-0-30) | – | – | 357 | – | Fertiliser spreader |
| NPK (15-15-15) | 157.5 | 157.5 | 157.5 | – | Fertiliser spreader |
| NPK (8-24-24) | 84 | 252 | 252 | – | Fertiliser spreader |
| Nitrosol UAN (30-0-0) | 382.5 | – | – | – | Sprayer |
| Yeast vinasse (Élesztővinasz) | 22.7 | 3.78 | 37.8 | +0.0028 | Sprayer |

## Manure, slurry, digestate, compost, soil

| Name | N kg | P₂O₅ kg | K₂O kg | OM (percentage points) | Spreader |
|---|--:|--:|--:|--:|---|
| Manure | 7 | 1.75 | 4.2 | +0.0008 | Manure spreader |
| Slurry | 4 | 1.7 | 5.0 | +0.00034 | Slurry spreader (tanker) |
| Digestate | 5.5 | 3.0 | 5.0 | +0.00038 | Slurry spreader (tanker) |
| Separated manure (solid fraction of slurry) * | set by the providing mod | 1.5 | 2.0 | +0.00084 | Manure spreader (set by the providing mod) |
| Compost * | set by the providing mod | 2.3 | 4.9 | +0.0022 | Manure spreader (set by the providing mod) |
| Soil (beet tare, Szalók map) | about 0.76 per t | 3.0 | 6.0 | +0.00022 | Set by the Szalók map |

\* Compatibility entries: the mod adds no product. The values apply only if another mod or map provides a fill type named `SEPARATED_MANURE` or `COMPOST`. That mod or map decides the N value, the spray type and so the machine.

## Base game products and lime

| Name | N kg | P₂O₅ kg | K₂O kg | OM (percentage points) | Spreader |
|---|--:|--:|--:|--:|---|
| Base game solid fertiliser | set by Precision Farming | 120 only if `baseFertilizer` is on, otherwise – | 120 only if `baseFertilizer` is on, otherwise – | – | Fertiliser spreader |
| Base game liquid fertiliser | set by Precision Farming | – | – | – | Sprayer |
| Carbolime (sugar factory lime sludge, Szalók map) | – | 18 | 1.2 | +0.00036 | Lime spreader |

## How to read the OM column

- OM values are the **real-world** gain per 1000 l per hectare. In game the mod multiplies them by 6 (`timeScale` on the VirtualTSZ server). See [Organic matter](EN-04-Organic-Matter).
- All OM, P and K values for manure, slurry, digestate, compost, soil, carbolime and vinasse are **estimates** (sources: [Sources](EN-11-Sources)). Shop fertiliser values follow from the percentage on the label, the density and 1000 l.
- Spreader types come from the spray type of each product: all shop solids use the fertiliser spray type, the two liquids need a sprayer.

## See also

- [Products and application](EN-05-Products-and-Application): prices, rates, automatic rate
- [Phosphorus](EN-02-Phosphorus) and [Potassium](EN-03-Potassium)
- [Organic matter](EN-04-Organic-Matter)
- [Sources](EN-11-Sources)
