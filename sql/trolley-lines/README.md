# Trolihálózat

**Alapvizsga-szintű feladat: járatok és megállók kész kapcsolótáblával, amely a sorrendet is tárolja.** Ajánlott idő: 60 perc.

Egy város trolihálózatának adatait kaptad meg. Egy járat több megállóban is megáll, egy megállóban több járat is megáll, ráadásul a megállók **sorrendje** is számít. Ezért a kapcsolótáblában nem csak két azonosító van, hanem egy sorszám is.

## A forrásfájl

A [`trolley-lines.sql`](trolley-lines.sql) `UTF-8` kódolású szkript. Létrehozza a `trolley_network` adatbázist, benne a három táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

**`stops`**: a megállók

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a megálló neve |
| `has_ticket_machine` | van-e jegyautomata (logikai) |
| `is_accessible` | akadálymentes-e (logikai) |

**`trolley_lines`**: a járatok

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a járat jele (`T1`, `T2`…) |
| `first_departure` | az első indulás ideje |
| `is_low_floor` | alacsony padlós-e (logikai) |

**`line_stops`**: melyik járat hol áll meg

| oszlop | jelentése |
|---|---|
| `line_id` | a járat azonosítója, idegen kulcs a `trolley_lines` táblára |
| `position` | hányadik megálló a járat útvonalán, 1-től számozva |
| `stop_id` | a megálló azonosítója, idegen kulcs a `stops` táblára |

Az elsődleges kulcs a `line_id` és a `position` együtt. Az adatbázis minden járatnak csak az egyik irányát tárolja. A város és a járatok kitaláltak.

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 4. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a szkriptet, és ellenőrizd, hogy 18 megálló, 6 járat és 36 útvonalsor van az adatbázisban! |
| 2. | A `Kórház` megállót átépítették, már akadálymentes. Módosítsd! |
| 3. | A `T3` járatot meghosszabbították: a `Ligetfürdő` után a **6. megállója** az új `Vadaspark` lett, amely akadálymentes, és van benne jegyautomata. Két `INSERT` kell hozzá, jó sorrendben. |
| 4. | Mely járatok indulnak **reggel 5 óra előtt**? A jelüket és az első indulásukat írd ki, a legkorábbival kezdve! |
| 5. | Mely `tér` végű megállókban **nincs** jegyautomata? Név szerint rendezd! |
| 6. | Hol áll meg a `T3` járat? A sorszámot és a megálló nevét írd ki, az útvonal sorrendjében! |
| 7. | **Járatonként** hány megálló van? A legtöbbel kezdd, azonos számnál a járat jele szerint rendezz! |
| 8. | Mely megállókban áll meg **legalább három** járat? A nevüket és a járatok számát írd ki, a legtöbbel kezdve, azonos számnál név szerint! |
| 9. | Hol kell még akadálymentesíteni? Írd ki azokat a **nem akadálymentes** megállókat, amelyekben **alacsony padlós** járat is megáll! Minden megálló egyszer szerepeljen, ábécérendben! |
| \* | Szorgalmi: melyik járattal juthatsz el átszállás nélkül az `Egyetem` megállótól a `Széchenyi tér` megállóig a tárolt irányban? Írd ki a járat jelét és a két megálló sorszámát! |

## Minta a kimenethez

**4. feladat**

| name | first_departure |
|---|---|
| T5 | 04:20:00 |
| T2 | 04:35:00 |
| T3 | 04:50:00 |

**5. feladat**

| name |
|---|
| Hársfa tér |
| Vasöntő tér |

**6. feladat**

| position | name |
|---:|---|
| 1 | Pályaudvar |
| 2 | Piac tér |
| 3 | Malom utca |
| 4 | Révész utca |
| 5 | Ligetfürdő |
| 6 | Vadaspark |

**7. feladat** (az első három sor a 6-ból)

| line | stops |
|---|---:|
| T1 | 7 |
| T4 | 7 |
| T2 | 6 |

**8. feladat**

| name | trolley_lines |
|---|---:|
| Széchenyi tér | 4 |
| Egyetem | 3 |
| Kórház | 3 |
| Könyvtár | 3 |
| Pályaudvar | 3 |
| Piac tér | 3 |
| Újtelep | 3 |

**9. feladat**

| name |
|---|
| Botanikus kert |
| Hársfa tér |
| Malom utca |
| Révész utca |
| Szőlőhegy |

**Szorgalmi**

| line | from_position | to_position |
|---|---:|---:|
| T4 | 2 | 4 |

> Ha a szorgalmi feladatban a `T1` is megjelenik, akkor a sorrendet még nem vizsgálod: a `T1` előbb áll meg a `Széchenyi tér` megállóban.

## Forrás

Az ötlet a 2021. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_kozep/k_infoism_21maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
