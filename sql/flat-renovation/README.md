# Lakásfelújítás

**Kezdő feladat: egy adatbázis és egyetlen tábla létrehozása, majd szűrés, számított oszlop és csoportosítás SQL-ben.** Ajánlott idő: 45 perc.

Egy család új padlót tesz az egész lakásba. Felmérték a helyiségeket, kiválasztották a burkolatokat, és most azt szeretnék tudni, miből mennyit vegyenek, és mennyibe fog kerülni. Készíts hozzá adatbázist, és válaszolj a kérdéseikre!

## A forrásfájl

A [`rooms-data.sql`](rooms-data.sql) `UTF-8` kódolású szkript. **Csak az adatokat** tartalmazza: tíz helyiséget szúr be a `renovation` adatbázis `rooms` táblájába. Az adatbázist és a táblát neked kell létrehoznod, pontosan ezekkel a nevekkel.

A `rooms` tábla oszlopai:

| oszlop | jelentése | követelmény |
|---|---|---|
| `id` | azonosító | elsődleges kulcs, magától növekszik |
| `name` | a helyiség neve | legfeljebb 30 karakter, kötelező, nem ismétlődhet |
| `flooring` | a burkolat típusa | legfeljebb 30 karakter, kötelező |
| `is_diagonal` | átlósan rakják-e le | logikai, kötelező, alapértéke hamis |
| `length_m`, `width_m` | a helyiség hossza és szélessége méterben | egy tizedesjegy, **pontosan tárolva**, kötelező |
| `price_per_m2` | 1 m² burkolat ára forintban | egész szám, kötelező |
| `discount_percent` | az árengedmény százaléka | egész szám, kötelező, alapértéke 0 |

## Követelmények

- **MariaDB**, a kliensprogram szabadon választható.
- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 4. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre a `renovation` adatbázist `utf8mb4` karakterkészlettel és magyar rendezéssel (`utf8mb4_hungarian_ci`)! |
| 2. | Hozd létre a `rooms` táblát a fenti leírás szerint! |
| 3. | Futtasd le a `rooms-data.sql` szkriptet, és egy lekérdezéssel ellenőrizd, hogy tíz sor van a táblában! |
| 4. | Mely helyiségekbe kerül `greslap`? A nevüket írd ki ábécérendben! |
| 5. | Hány olyan helyiség van, amelynek a hossza **vagy** a szélessége nagyobb 4 méternél? |
| 6. | Írd ki minden helyiség nevét és alapterületét, a legnagyobbal kezdve! |
| 7. | A bolt a laminált padlóra 12 százalék engedményt ad. Módosítsd **egyetlen utasítással** az összes érintett sort! |
| 8. | **Burkolattípusonként** hány helyiség van, és mennyi az összes alapterületük? A legnagyobb területtel kezdd! |
| 9. | Az átlósan lerakott burkolatból a vágási veszteség miatt **15 százalékkal többet** kell venni, és csak egész négyzetmétert lehet vásárolni, ezért a mennyiséget **felfelé** kell kerekíteni. Írd ki az átlósan burkolt helyiségek nevét, a szükséges mennyiséget és az engedménnyel csökkentett árat egész forintra kerekítve, név szerint rendezve! |
| \* | Szorgalmi: mennyibe kerül az egész lakás burkolata? Ahol nem átlósan raknak, ott 5 százalék ráhagyással számolj, és ott is egész négyzetméterre kerekíts felfelé! |

## Minta a kimenethez

**4. feladat**

| name |
|---|
| Előszoba |
| Étkező |
| Fürdőszoba |
| Konyha |

**5. feladat**

| large_rooms |
|---:|
| 4 |

**6. feladat** (az első négy sor)

| name | area_m2 |
|---|---:|
| Nappali | 23.52 |
| Háló | 14.35 |
| Gyerekszoba | 12.16 |
| Konyha | 10.08 |

**7. feladat:** az utasítás 2 sort módosít.

**8. feladat**

| flooring | rooms | total_area_m2 |
|---|---:|---:|
| szalagparketta | 2 | 37.87 |
| greslap | 4 | 32.18 |
| laminált padló | 2 | 22.02 |
| járólap | 2 | 7.62 |

**9. feladat**

| name | needed_m2 | cost |
|---|---:|---:|
| Étkező | 11 | 68162 |
| Konyha | 12 | 74358 |
| Nappali | 28 | 226548 |

**Szorgalmi**

| total_cost |
|---:|
| 760890 |

> Ha a 6. feladatban `23.51999853…` alakú számokat kapsz, a hossznak és a szélességnek `FLOAT` típust adtál. Nézd meg, melyik típus tárolja pontosan a tizedesjegyeket!

## Forrás

Az ötlet a 2015. májusi középszintű informatikai alapismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2015tavasz_kozep/k_infoism_15maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
