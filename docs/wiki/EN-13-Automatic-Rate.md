🇭🇺 [Magyar változat](HU-13-Automata-adagolas)

# Automatic rate: raise P and K from the map

**Switch the automatic rate on, and the spreader spreads exactly the gap between the soil and its target. This page is the short version: which product, which key, and where the nitrogen limit bites.**

## The keys

All keys can be rebound in the game's key settings. The mod has its own actions and does not share Precision Farming's keys.

| Key | What it does |
|---|---|
| **`Left Alt + ,`** | **Switch the mod's automatic rate on or off.** Only for products **without nitrogen** (triple superphosphate, single superphosphate, potassium chloride 60, Patentkali). |
| **`Left Alt + B`** | **Choose the base nutrient** (N, P or K): which nutrient the automatic rate fills up. Cycles through the nutrients the product contains. |
| `Left Alt + K` / `Left Alt + M` | Raise / lower the manual rate (products without nitrogen, automatic rate off) |
| `Left Alt + .` | Cycle the minimap layer (Auto, Nitrogen, Phosphorus, Potassium, Organic matter) |
| Precision Farming's own automatic button | The automatic rate for products **with nitrogen** (MAP, NPK, yeast vinasse, manures). See its key in the key settings. |

The HUD shows the current mode and base, for example `AUTO P | MAP (11-52-0): 160 l/ha`.

## Which product, which switch

| You want to raise | Product | Switch it on with | Base nutrient |
|---|---|---|---|
| **Phosphorus** only | Triple superphosphate, single superphosphate | `Left Alt + ,` | P (the only one) |
| **Potassium** only | Potassium chloride 60, Patentkali | `Left Alt + ,` | K (the only one) |
| **Phosphorus** together with nitrogen | **MAP (11-52-0)** | PF's automatic button | **P by default** |
| **Phosphorus and potassium** | NPK (8-24-24) | PF's automatic button | P by default, `Left Alt + B` for K or N |
| Balanced NPK | NPK (15-15-15) | PF's automatic button | N by default, `Left Alt + B` for P or K |
| Nitrogen only | CAN 27, urea, Nitrosol | PF's automatic button | N, the mod does not interfere |

Changing the product resets the base nutrient to its default.

## Can I use MAP to raise phosphorus automatically?

**Yes.** MAP's default base is **P**, because phosphorus is its largest content (52 %). Put MAP in the spreader, switch on Precision Farming's automatic button, and check that the HUD line starts with `AUTO P`. The spreader then applies the litres the P map needs: the gap shown in the field info box.

**But the nitrogen of MAP counts.** MAP is 11 % nitrogen, so Precision Farming manages it. The P-based rate **never applies more nitrogen than Precision Farming's own automatic rate would apply at that spot**. This protects the field from a nitrogen overdose, which is punished hard. The consequences:

- Where the nitrogen map is already at its target, the rate falls towards **0**, even if phosphorus is still missing.
- With a large phosphorus gap and a field that does not need nitrogen, the nitrogen limit is reached first and the gap stays open.
- The same holds for every product with nitrogen (MAP, NPK, yeast vinasse) when the base is P or K.
- **The HUD tells you.** When the nitrogen limit cuts the rate, a third line appears under the nutrient line: "Limited by nitrogen: use a nitrogen-free product for the rest".

**Rule of thumb:**

- The field needs **phosphorus and nitrogen**: MAP with the automatic rate is a good fit.
- The field needs **phosphorus, but nitrogen is fine**: use **triple superphosphate** or **single superphosphate**. They have no nitrogen, so nothing caps the rate (only the 2500 l/ha ceiling).
- The same for potassium: potassium chloride 60 or Patentkali for a pure potassium gap.

## How the rate is worked out

- Nutrient to apply (kg/ha) = target value − current value, never below zero. It is the gap in the field info box with the sign flipped.
- The litres per hectare follow from the nutrient content of the product, at most 2500 l/ha (potassium chloride: 450 l/ha).
- The soil pH is ignored: an acid field still gets only the gap to the target, lime fixes the pH.
- At or above the target the rate is zero.

Full explanation, with examples and the nitrogen steps: [Products and application](EN-05-Products-and-Application).

## Before you start

- **Take a soil sample.** Where no data is revealed (unsampled soil, or off the field) the automatic rate gives no value: with a P or K base the machine spreads nothing. See [Getting started](EN-01-Getting-Started).
- **Rounding.** Precision Farming handles nitrogen in 5 kg N/ha steps, so for products with nitrogen the rate can differ from the wanted value by about ±16–30 l/ha. Nitrogen-free products have no such rounding.
- **Product lock.** The same product counts on a pixel only once until tillage, sowing or harvest. Spread the whole amount in one pass.
- **The manual rate is not saved.** After loading it returns to the default.
- **Seeders with a fertiliser tank** use the same keys and the same automatic rate.

## See also

- [Products and application](EN-05-Products-and-Application): products, prices, the lock, HUD, help pages
- [Nutrient content of every product](EN-12-Nutrient-Summary)
- [Known limitations](EN-10-Known-Limitations): why the automatic rate sometimes spreads nothing
