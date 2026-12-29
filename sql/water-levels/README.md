# Vízállás

**Alapvizsga-szintű feladat: mérési adatok tisztítása és lekérdezése, dátumokkal, legkisebb és legnagyobb értékkel, havi átlaggal.** Ajánlott idő: 60 perc.

A folyók mellett vízmércék mutatják, milyen magasan áll a víz. A mért érték **negatív is lehet**: a vízmérce nullpontja nem a meder alja, hanem egy régen rögzített magasság. Ha a víz eléri a riasztási szintet, készültséget rendelnek el. Egy év méréseit kaptad meg, de néhány hiba is van bennük.

## A forrásfájl

A [`water-levels.sql`](water-levels.sql) `UTF-8` kódolású szkript. Létrehozza a `water_levels` adatbázist, benne a két táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

**`gauges`**: a vízmércék

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `city` | a város, ahol a vízmérce áll |
| `river` | a folyó neve |
| `alert_cm` | a riasztási szint centiméterben |

**`measurements`**: a mérések, vízmércénként havonta három

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `gauge_id` | a vízmérce azonosítója, idegen kulcs a `gauges` táblára |
| `measured_on` | a mérés napja |
| `level_cm` | a mért vízállás centiméterben |

A városok és a folyók valódiak, a riasztási szintek és a mérések kitaláltak.

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 4. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a szkriptet, és ellenőrizd, hogy 6 vízmérce és 219 mérés van az adatbázisban! |
| 2. | Minden mérés 2025-ös, néhány sorba mégis tízéves dátum került. Töröld az összes **2025 előtti** mérést! Előbb nézd meg egy `SELECT`-tel, mit fogsz törölni. |
| 3. | Baja a Duna mellett van, az adatbázisban viszont a Tisza szerepel. Javítsd ki! |
| 4. | **Folyónként** hány vízmérce van? A folyó neve szerint rendezd! |
| 5. | Hol és mikor mérték a **legalacsonyabb** vízállást? A várost, a napot és az értéket írd ki! |
| 6. | Mikor és hol **érte el vagy haladta meg** a víz a riasztási szintet? Írd ki a várost, a napot, és hogy hány centiméterrel volt a szint fölött, a legnagyobb értékkel kezdve! Azonos értéknél a korábbi mérés legyen előbb. |
| 7. | **Városonként** mennyi volt a legalacsonyabb és a legmagasabb vízállás, és mekkora a kettő különbsége? A legnagyobb különbséggel kezdd! |
| 8. | Mennyi volt **Szegeden** a vízállás **havi átlaga** egy tizedesjegyre kerekítve? A hónap sorszámát és az átlagot írd ki, időrendben! |
| \* | Szorgalmi: városonként melyik napon volt a legmagasabb a víz? A várost, a napot és az értéket írd ki, a város neve szerint rendezve! Ha egy városban több napon is ugyanaz volt a legnagyobb érték, mindegyik jelenjen meg! |

## Minta a kimenethez

**2. feladat:** az utasítás 3 sort töröl, 216 mérés marad.

**4. feladat**

| river | gauges |
|---|---:|
| Duna | 2 |
| Tisza | 4 |

**5. feladat**

| city | measured_on | level_cm |
|---|---|---:|
| Záhony | 2025-08-21 | -117 |

**6. feladat**

| city | measured_on | above_alert_cm |
|---|---|---:|
| Szolnok | 2025-03-21 | 28 |
| Szolnok | 2025-04-01 | 28 |
| Szeged | 2025-03-21 | 27 |
| Szeged | 2025-04-01 | 23 |

**7. feladat**

| city | lowest_cm | highest_cm | difference_cm |
|---|---:|---:|---:|
| Szolnok | -109 | 678 | 787 |
| Szeged | 52 | 677 | 625 |
| Tokaj | 34 | 618 | 584 |
| Záhony | -117 | 464 | 581 |
| Baja | 146 | 604 | 458 |
| Budapest | 101 | 551 | 450 |

**8. feladat** (az első négy sor a 12-ből)

| month | average_cm |
|---:|---:|
| 1 | 360.3 |
| 2 | 490.0 |
| 3 | 652.0 |
| 4 | 621.7 |

**Szorgalmi** (az első öt sor a 7-ből)

| city | measured_on | level_cm |
|---|---|---:|
| Baja | 2025-06-01 | 604 |
| Budapest | 2025-06-01 | 551 |
| Szeged | 2025-03-21 | 677 |
| Szolnok | 2025-03-21 | 678 |
| Szolnok | 2025-04-01 | 678 |

## Forrás

Az ötlet a 2020. októberi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
