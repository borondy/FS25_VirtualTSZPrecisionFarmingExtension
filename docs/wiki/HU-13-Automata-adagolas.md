🇬🇧 [English version](EN-13-Automatic-Rate)

# Automata adagolás: P és K emelése a térképből

**Kapcsold be az automatát, és a szóró pontosan annyit juttat ki, amennyi a talaj és a célérték között hiányzik. Ez az oldal a rövid változat: melyik termék, melyik billentyű, és hol szól bele a nitrogénkorlát.**

## A billentyűk

Mindegyik átköthető a játék billentyűbeállításaiban. A mod saját műveleteket használ, és nem osztozik a Precision Farming billentyűin.

| Billentyű | Mit csinál |
|---|---|
| **`Bal Alt + ,`** | **A mod automatájának be- és kikapcsolása.** Csak a **nitrogén nélküli** termékeknél (Tripleszuperfoszfát, Szuperfoszfát, Kálisó 60, Patentkali). |
| **`Bal Alt + B`** | **Alap tápanyag kiválasztása** (N, P vagy K): melyik tápanyagot töltse fel az automata. Körbelép a termékben lévő tápanyagokon. |
| `Bal Alt + K` / `Bal Alt + M` | Kézi mennyiség növelése / csökkentése (nitrogén nélküli termék, kikapcsolt automata) |
| `Bal Alt + .` | Minitérkép-réteg váltása (Automatikus, Nitrogén, Foszfor, Kálium, Szerves anyag) |
| A Precision Farming saját automata gombja | Az automata a **nitrogént tartalmazó** termékeknél (MAP, NPK, Élesztővinasz, trágyák). A billentyűje a billentyűbeállításokban látszik. |

A HUD mutatja az aktuális módot és alapot, például `AUTO P | MAP (11-52-0): 160 l/ha`.

## Melyik termék, melyik kapcsoló

| Mit szeretnél emelni | Termék | Bekapcsolás | Alap tápanyag |
|---|---|---|---|
| Csak **foszfor** | Tripleszuperfoszfát, Szuperfoszfát | `Bal Alt + ,` | P (az egyetlen) |
| Csak **kálium** | Kálisó 60, Patentkali | `Bal Alt + ,` | K (az egyetlen) |
| **Foszfor** nitrogénnel együtt | **MAP (11-52-0)** | a PF automata gombja | **alapból P** |
| **Foszfor és kálium** | NPK (8-24-24) | a PF automata gombja | alapból P, `Bal Alt + B` a K-hoz vagy N-hez |
| Kiegyensúlyozott NPK | NPK (15-15-15) | a PF automata gombja | alapból N, `Bal Alt + B` a P-hez vagy K-hoz |
| Csak nitrogén | Pétisó 27, Karbamid, Nitrosol | a PF automata gombja | N, a mod nem szól bele |

Terméket váltva az alap tápanyag visszaáll az alapértelmezésre.

## Használhatom a MAP-ot a foszfor automatikus emelésére?

**Igen.** A MAP alapértelmezett alapja a **P**, mert a foszfor a legnagyobb tartalma (52 %). Tedd a MAP-ot a szóróba, kapcsold be a Precision Farming automata gombját, és nézd meg, hogy a HUD sora `AUTO P`-vel kezdődik-e. A szóró ekkor azt a mennyiséget juttatja ki, amelyet a P térkép kér: a mezőinfóban látható hiányt.

**De a MAP nitrogénje beleszámít.** A MAP 11 % nitrogént tartalmaz, ezért a Precision Farming kezeli. A P-alapú mennyiség **sosem juttat ki több nitrogént, mint amennyit a Precision Farming saját automatája az adott ponton kijuttatna**. Ez védi a mezőt a nitrogén-túladagolástól, amit a játék keményen bünteti. Ennek következményei:

- Ahol a nitrogéntérkép már eléri a célt, a mennyiség **0** felé csökken, akkor is, ha foszfor még hiányzik.
- Nagy foszforhiánynál és olyan mezőn, amelynek nincs szüksége nitrogénre, a nitrogénkorlát előbb elfogy, és a hiány nyitva marad.
- Ugyanez igaz minden nitrogént tartalmazó termékre (MAP, NPK, Élesztővinasz), ha az alap P vagy K.
- **A HUD jelzi.** Ha a nitrogénkorlát levágja a mennyiséget, a tápanyagsor alatt harmadik sor jelenik meg: „Nitrogén korlátozza: a maradékhoz nitrogénmentes terméket használj”.

**Ökölszabály:**

- A mezőnek **foszfor és nitrogén** is kell: a MAP az automatával jó választás.
- A mezőnek **foszfor kell, de a nitrogén rendben van**: használj **Tripleszuperfoszfátot** vagy **Szuperfoszfátot**. Nincs bennük nitrogén, így semmi nem korlátozza a mennyiséget (csak a 2500 l/ha plafon).
- Ugyanez a káliumra: Kálisó 60 vagy Patentkali a tiszta káliumhiányra.

## Hogyan számol az automata

- Kijuttatandó tápanyag (kg/ha) = célérték − aktuális érték, nullánál nem kevesebb. Ez a mezőinfó hiánya előjel nélkül.
- A l/ha a termék tápanyagtartalmából jön, legfeljebb 2500 l/ha (Kálisó 60: 450 l/ha).
- A talaj pH-ját figyelmen kívül hagyja: a savanyú mezőre is csak a célig hiányzó mennyiség kerül, a pH-t a mész javítja.
- A célértéken vagy fölötte a mennyiség nulla.

A teljes magyarázat példákkal és a nitrogénlépcsőkkel: [Termékek és kijuttatás](HU-05-Termekek-es-kijuttatas).

## Mielőtt elkezded

- **Végezz talajmintavételt.** Ahol nincs felfedett adat (nem mintázott talaj, vagy a mezőn kívül), az automata nem ad értéket: P vagy K alapnál a gép semmit nem szór. Lásd [Első lépések](HU-01-Elso-lepesek).
- **Kerekítés.** A Precision Farming a nitrogént 5 kg N/ha lépésekben kezeli, ezért a nitrogént tartalmazó termékeknél a mennyiség kb. ±16–30 l/ha-ral eltérhet a kívántól. A nitrogén nélküli termékeknél nincs ilyen kerekítés.
- **Termékzár.** Ugyanaz a termék egy pixelre csak egyszer számít, amíg talajművelés, vetés vagy betakarítás fel nem oldja. A teljes mennyiséget egy menetben szórd ki.
- **A kézi mennyiség nem mentődik.** Betöltés után az alapértékre áll.
- **Műtrágyatartályos vetőgépek** ugyanezeket a billentyűket és ugyanazt az automatát használják.

## Lásd még

- [Termékek és kijuttatás](HU-05-Termekek-es-kijuttatas): termékek, árak, a zár, HUD, súgóoldalak
- [Minden termék tápanyagtartalma](HU-12-Tapanyag-osszesito)
- [Ismert korlátok](HU-10-Ismert-korlatok): miért nem szór néha semmit az automata
