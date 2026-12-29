# Pályázatok és számlák

**Haladó feladat: harminc pályázat ezer számlája, kerethez mért százalékkal, túlköltéssel és halmozott összeggel.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy pályázati iroda harminc pályázat költségeit követi. Minden számlát egy költségtípushoz sorolnak. A típus kódjának első betűje a kategória: az `A` a működési költség, a `C` az eszközvásárlás. A két kategóriára külön keretet terveztek, és a keretet nem illik túllépni.

## A forrásfájl

### MariaDB-ben

A [`grant-invoices.mariadb.sql`](grant-invoices.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `grant_invoices` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`grant-invoices.tsql.sql`](grant-invoices.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `grant_invoices` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `grant_invoices.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`grant-invoices.sqlite.sql`](grant-invoices.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`cost_types`**: a költségtípusok (10 sor)

| oszlop | jelentése |
|---|---|
| `code` | a típus kódja, például `A5`, elsődleges kulcs |
| `name` | a megnevezése |

**`grants`**: a pályázatok (30 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `planned_a` | az `A` kategória kerete forintban |
| `planned_c` | a `C` kategória kerete forintban |

**`invoices`**: a számlák (998 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `invoice_number` | a számla száma |
| `issued_on` | a kiállítás napja |
| `amount` | a végösszeg forintban |
| `grant_id` | a pályázat azonosítója, idegen kulcs a `grants` táblára |
| `cost_type` | a költségtípus kódja, idegen kulcs a `cost_types` táblára |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az **512-es** azonosítójú számlát rossz típushoz rögzítették. Tedd át az `A8` (szállás) alá! |
| 3. | Vegyél fel egy új költségtípust: a kódja `A10`, a megnevezése `Humánerőforrás-fejlesztés`! |
| 4. | A `C1` típushoz csak **100 000 forintot meg nem haladó** számla tartozhat. Melyek a szabálytalan számlák? A számla számát, a dátumát és az összegét írd ki, a legnagyobbal kezdve! |
| 5. | **Költségtípusonként** hány számla érkezett, és mennyi az összegük? A megnevezést is írd ki, a legnagyobb összeggel kezdve! Az a típus is szerepeljen **nullával**, amelyikhez nincs számla. |
| 6. | Mely pályázatok lépték túl a **teljes keretüket** (a két kategória együtt)? Az azonosítót, a keretet, a túllépés összegét és a felhasznált százalékot írd ki, a százalékot két tizedesjegyre kerekítve! Az öt legnagyobb összegű túllépés kell, a legnagyobbal kezdve. |
| 7. | Mely pályázatok lépték túl **mindkét** kategória keretét külön-külön is? Az azonosítót és a két túllépés összegét írd ki forintban, az azonosító szerint! |
| 8. | Melyik pályázat adta be a legtöbb számlát **azonos napon**? A pályázat azonosítóját, a napot és a számlák számát írd ki! Holtversenynél mindegyik jelenjen meg, a nap szerint rendezve. |
| \* | Szorgalmi: hogyan nőtt a költés **2018-ban**? Havonta írd ki az adott hónap összegét és az év elejétől **halmozott** összeget, a hónapok sorrendjében! |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `MONTH(d)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `IFNULL(x, 0)`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Hónap a dátumból: `MONTH(d)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `ISNULL(x, 0)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.
- Hiányzó érték helyettesítése: `COALESCE(x, 0)` vagy `IFNULL(x, 0)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| invoice_number | issued_on | amount |
|---|---|---:|
| HRST-9956 | 2017-05-14 | 100873 |
| HNDZ-2167 | 2018-02-14 | 100686 |
| FSHW-3095 | 2018-01-17 | 100522 |
| HXRW-5541 | 2017-08-21 | 100273 |
| HAHU-7537 | 2017-05-10 | 100007 |

**5. feladat**

| cost_type | invoices | total_amount |
|---|---:|---:|
| 100 ezer alatti tárgyi eszközök | 210 | 15917933 |
| Kommunikációs költségek | 94 | 2044504 |
| Szállítás költségei | 93 | 2030468 |
| Adminisztráció költségei | 97 | 2009849 |
| Utazás költségei | 98 | 1962923 |
| Élelmiszer, étkezés költségei | 89 | 1814004 |
| Sokszorosítás költségei | 82 | 1766278 |
| Bérleti díjak | 83 | 1681290 |
| Jármű üzemeltetés | 79 | 1676625 |
| Szállás | 73 | 1426048 |
| Humánerőforrás-fejlesztés | 0 | 0 |

**6. feladat**

| id | budget | overspent | used_percent |
|---:|---:|---:|---:|
| 3 | 1240000 | 4745 | 100.38 |
| 12 | 1060000 | 4411 | 100.42 |
| 7 | 1190000 | 4156 | 100.35 |
| 24 | 970000 | 4092 | 100.42 |
| 27 | 910000 | 4080 | 100.45 |

**7. feladat**

| id | overspent_a | overspent_c |
|---:|---:|---:|
| 3 | 1119 | 3626 |
| 7 | 1403 | 2753 |
| 11 | 255 | 2896 |
| 12 | 3121 | 1290 |
| 20 | 1050 | 719 |
| 29 | 1866 | 1330 |

**8. feladat**

| grant_id | issued_on | invoices |
|---:|---|---:|
| 12 | 2017-06-02 | 3 |
| 2 | 2017-09-10 | 3 |
| 30 | 2018-02-19 | 3 |

**Szorgalmi**

| month | amount | running_total |
|---:|---:|---:|
| 1 | 3305828 | 3305828 |
| 2 | 2880951 | 6186779 |
| 3 | 2923164 | 9109943 |
| 4 | 2604466 | 11714409 |

> A halmozott összeg ablakfüggvénnyel egyszerű: `SUM(x) OVER (ORDER BY …)` az addigi sorok összegét adja.

## Forrás

A 2018. októberi emelt szintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_emelt/e_infoism_18okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
