# Családi fogadó

**Vizsgaszintű feladat: egy hétszobás fogadó féléves foglalásai, vendégéjszakákkal és szabad szobák keresésével.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A hét törpéről elnevezett szobákkal várja a vendégeit egy vidéki családi fogadó. Az első félév foglalásai egy adatbázisban vannak. A tulajdonos a forgalomra kíváncsi, a recepciós pedig arra, melyik szobát adhatja ki a hónap végén.

## A forrásfájl

### MariaDB-ben

A [`family-inn.mariadb.sql`](family-inn.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `family_inn` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`family-inn.tsql.sql`](family-inn.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `family_inn` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `family_inn.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`family-inn.sqlite.sql`](family-inn.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`rooms`**: a szobák (7 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a szoba neve |
| `beds` | az ágyak száma |
| `extra_beds` | ennyi pótágy tehető be |

**`guests`**: a vendégek, akik a foglalást intézték (277 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a vendég neve |
| `postal_code` | a lakcím irányítószáma, szövegként |

**`bookings`**: a foglalások 2016 első félévében (280 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `guest_id` | a vendég azonosítója, idegen kulcs a `guests` táblára |
| `room_id` | a szoba azonosítója, idegen kulcs a `rooms` táblára |
| `arrival` | az érkezés napja |
| `departure` | a távozás napja |
| `people` | hányan laktak a szobában |

A vendégek kitaláltak. A **vendégéjszaka** a létszám és az éjszakák számának szorzata: ha négyen három éjszakát töltenek el, az 12 vendégéjszaka. Az `arrival` és a `departure` különbsége az éjszakák száma.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A `Vidor` szobába egy új ágyat vettek, így már **három** ágy van benne. Módosítsd! |
| 3. | A 100-as azonosítójú vendég **öt főre** foglal a 2-es azonosítójú szobába, 2016. június 28-tól június 30-ig. Vedd fel a foglalást! |
| 4. | Hány vendég jött **Borsod-Abaúj-Zemplén** megyéből? Az ottani irányítószámok 3400 és 3999 közé esnek, a két határt is beleértve. |
| 5. | Kik a **visszatérő** vendégek, vagyis kiknek van egynél több foglalása? A nevüket és a foglalásaik számát írd ki, a vendég azonosítója szerint! |
| 6. | **Szobánként** hányan szálltak meg, és hány vendégéjszakát töltöttek el? A legtöbb vendégéjszakával kezdd! |
| 7. | **Szobánként** a foglalások hány százalékánál kellett pótágy, mert többen voltak, mint ahány ágy van? A szobát, a foglalások számát és a százalékot írd ki egy tizedesjegyre kerekítve, a legnagyobb aránnyal kezdve! |
| 8. | Mely szobák **szabadok** június 28. és 30. között, és hány főt lehet bennük elhelyezni pótággyal együtt? Az a szoba szabad, amelynek egyetlen foglalása sem ütközik ezzel az idővel. A szoba azonosítója szerint rendezd! |
| \* | Szorgalmi: melyik volt **havonta** az a szoba, amelyikben a legtöbb vendégéjszakát töltötték? A hónapot az érkezés napja adja. A hónap sorszámát, a szobát és a vendégéjszakák számát írd ki, a hónapok sorrendjében! |

## Segítség

### MariaDB-ben

- Két dátum között eltelt napok: `DATEDIFF(later, earlier)`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.
- Hónap a dátumból: `MONTH(d)`.

### T-SQL-ben

- Két dátum között eltelt napok: `DATEDIFF(day, earlier, later)`. A korábbi áll elöl.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Hónap a dátumból: `MONTH(d)`.

### SQLite-ban

- Két dátum között eltelt napok: `julianday(later) - julianday(earlier)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Hónap a dátumból: `CAST(strftime('%m', d) AS INTEGER)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| guests |
|---:|
| 14 |

**5. feladat**

| name | bookings |
|---|---:|
| Váradi Henrik | 2 |
| Budai Réka | 2 |
| Vincze Marcell | 2 |
| Simon Júlia | 2 |

**6. feladat**

| room | guests | guest_nights |
|---|---:|---:|
| Szende | 203 | 713 |
| Szundi | 231 | 703 |
| Tudor | 168 | 569 |
| Morgó | 176 | 540 |
| Hapci | 174 | 534 |
| Vidor | 132 | 435 |
| Kuka | 46 | 181 |

**7. feladat**

| room | bookings | extra_bed_percent |
|---|---:|---:|
| Szende | 37 | 83.8 |
| Szundi | 46 | 82.6 |
| Hapci | 43 | 79.1 |
| Morgó | 43 | 76.7 |
| Kuka | 32 | 43.8 |
| Tudor | 38 | 42.1 |
| Vidor | 42 | 35.7 |

**8. feladat**

| room | capacity |
|---|---:|
| Szende | 7 |
| Kuka | 2 |

**Szorgalmi**

| month | room | guest_nights |
|---:|---|---:|
| 1 | Szende | 128 |
| 2 | Szundi | 113 |
| 3 | Szende | 127 |
| 4 | Szende | 121 |
| 5 | Szundi | 129 |
| 6 | Szende | 130 |

> Két időszak akkor ütközik, ha mindkettő **előbb kezdődik, mint ahogy a másik véget ér**. A távozás napján már jöhet az új vendég.

> A szorgalmi feladatnál segít, ha a havi összesítést előbb elnevezed: `WITH monthly AS (…) SELECT …`. Mindhárom rendszer ismeri.

## Forrás

A 2017. májusi emelt szintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_emelt/e_infoism_17maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
