# Gitárosok és zenekarok

**Alapvizsga-szintű feladat: kapcsolótábla létrehozása összetett kulccsal, majd lekérdezések három táblából.** Ajánlott idő: 60 perc.

Egy zenekarban több gitáros is játszhat, és egy gitáros élete során több zenekarban is megfordulhat. Ez **több-több kapcsolat**, ezért a zenekarok és a gitárosok táblája mellé egy harmadikra is szükség van. Ezt neked kell elkészítened.

## A forrásfájlok

Mindkét szkript `UTF-8` kódolású.

- A [`guitar-bands.sql`](guitar-bands.sql) létrehozza a `guitar_bands` adatbázist, benne a `bands` és a `guitarists` táblát, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindent töröl, és elölről kezdheted.
- A [`band-members.sql`](band-members.sql) **csak adatokat** tartalmaz a `band_members` kapcsolótáblához. Akkor futtasd, amikor a táblát már létrehoztad.

**`bands`**: a zenekarok

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a zenekar neve |
| `founded_year` | az alapítás éve |
| `genre` | a stílusa |

**`guitarists`**: a gitárosok

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a gitáros neve |
| `nationality` | a nemzetisége; `NULL`, ha nem ismert |
| `birth_year` | a születési éve |

**`band_members`**: ki melyik zenekarban játszott; **ezt te hozod létre**

| oszlop | jelentése | követelmény |
|---|---|---|
| `band_id` | a zenekar azonosítója | egész szám, kötelező, idegen kulcs |
| `guitarist_id` | a gitáros azonosítója | egész szám, kötelező, idegen kulcs |
| `joined_year` | a belépés éve | egész szám, kötelező |
| `left_year` | a kilépés éve | egész szám; `NULL`, ha még most is tag |

Az elsődleges kulcs a `band_id` és a `guitarist_id` **együtt**. A zenekarok és a zenészek kitaláltak.

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 5. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a `guitar-bands.sql` szkriptet, és ellenőrizd, hogy 10 zenekar és 14 gitáros van az adatbázisban! |
| 2. | Hozd létre a `band_members` kapcsolótáblát az összetett elsődleges kulccsal és a két idegen kulccsal! |
| 3. | Futtasd le a `band-members.sql` szkriptet! 22 sor kerül a táblába. |
| 4. | Próbáld ki, védik-e a kulcsok az adatokat! Írj két `INSERT` utasítást: az egyik az 1-es zenekarba **másodszor** is felveszi az 1-es gitárost, a másik a nem létező **99-es** zenekarba vesz fel valakit. Mindkettőnek hibát kell adnia. A hibaüzenetet másold megjegyzésbe az utasítás alá, az utasítást pedig tedd szintén megjegyzésbe! |
| 5. | Milyen nemzetiségű gitárosok vannak? Mindegyik nemzetiség egyszer szerepeljen, ábécérendben, az ismeretlen ne jelenjen meg! |
| 6. | Mely zenekarok neve áll **legalább három szóból**? Név szerint rendezd! |
| 7. | Kik gitároztak az `Esti Villamos` zenekarban, és mettől meddig? A belépés éve szerint rendezd, azonos évnél név szerint! |
| 8. | Kik játszottak **legalább két** zenekarban? A nevüket és a zenekarok számát írd ki, a legtöbbel kezdve, azonos számnál név szerint! |
| 9. | **Zenekaronként** hány gitáros szerepel az adatbázisban? Az a zenekar is jelenjen meg, amelyikhez **egy sem** tartozik! A legkisebb számmal kezdd, azonos számnál név szerint rendezz! |
| \* | Szorgalmi: mely zenekaroknak nincs **jelenleg** gitárosa, mert mindenki kilépett, vagy soha nem is volt? |

## Minta a kimenethez

**4. feladat**

```plaintext
ERROR 1062: Duplicate entry '1-1' for key 'PRIMARY'
ERROR 1452: Cannot add or update a child row: a foreign key constraint fails
```

A hibaüzenet szövege hosszabb is lehet, a számának kell egyeznie.

**5. feladat**

| nationality |
|---|
| cseh |
| lengyel |
| magyar |
| osztrák |
| román |
| szlovák |

**6. feladat**

| name |
|---|
| Északi Fény Zenekar |
| Kóbor Macskák Klubja |
| Lassú Víz Partot Mos |

**7. feladat**

| name | joined_year | left_year |
|---|---:|---:|
| Bodnár Ákos | 1998 | NULL |
| Vadas Miklós | 1998 | 2006 |
| Kelemen Réka | 2007 | NULL |

**8. feladat**

| name | bands |
|---|---:|
| Vadas Miklós | 3 |
| Bíró Levente | 2 |
| Bodnár Ákos | 2 |
| Franz Eder | 2 |
| Hegedűs Bálint | 2 |
| Kelemen Réka | 2 |
| Marek Zielski | 2 |
| Pavel Krajčí | 2 |
| Tomáš Dvorský | 2 |

**9. feladat** (az első három sor a 10-ből)

| name | guitarists |
|---|---:|
| Porcelán | 0 |
| Hetedik Emelet | 2 |
| Lassú Víz Partot Mos | 2 |

**Szorgalmi**

| name |
|---|
| Porcelán |
| Rozsdás Húrok |
| Tranzit |

> Ha a 9. feladatban a gitáros nélküli zenekar mellett 1 áll 0 helyett, gondold végig, mit számol a `COUNT(*)`, és mit a `COUNT(oszlop)`!

## Forrás

Az ötlet a 2024. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_kozep/k_infoism_24maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
