# Űrmozi

**Haladó feladat: egy tematikus mozihónap vetítései és jegyei, kedvezményes árakkal és olyan vendégekkel, akik minden művészfilmet láttak.** Ajánlott idő: 90 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Egy kis mozi márciusban csak űrfilmeket játszott. Tizenhárom film ment, nyolcvanöt vetítéssel. A jegyek egy részét 25 vagy 50 százalékos kedvezménnyel adták el. Lássuk, melyik film hozta a legtöbb pénzt, és ki volt a legkitartóbb néző!

## A forrásfájl

### MariaDB-ben

A [`cinema.mariadb.sql`](cinema.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `cinema` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`cinema.tsql.sql`](cinema.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `cinema` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `cinema.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`cinema.sqlite.sql`](cinema.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`genres`**: a műfajok (4 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a műfaj neve |

**`films`**: a filmek (13 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `title` | a cím |
| `genre_id` | a műfaj azonosítója, idegen kulcs a `genres` táblára |
| `ticket_price` | a teljes árú jegy forintban |

**`screenings`**: a vetítések (85 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `film_id` | a film azonosítója, idegen kulcs a `films` táblára |
| `held_on` | a vetítés napja |
| `starts_at` | a kezdés |

**`guests`**: a nézők (148 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a néző neve |

**`tickets`**: az eladott jegyek (2396 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `screening_id` | a vetítés azonosítója, idegen kulcs a `screenings` táblára |
| `guest_id` | a néző azonosítója, idegen kulcs a `guests` táblára |
| `discount` | a kedvezmény **százaléka**: 0, 25 vagy 50 |

A nézők kitaláltak. Egy jegy ára a kedvezmény után: `ticket_price * (100 - discount) / 100`.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. és a 3. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Az `Interstellar` magyar címe **Csillagok között**. Írd át! |
| 3. | Áprilisban rajzfilmek is lesznek. Vegyél fel egy új műfajt `Animációs` néven! |
| 4. | Melyek voltak a **20 órakor** kezdődő vetítések? A napot és a film címét írd ki, időrendben! |
| 5. | **Műfajonként** hány film és hány vetítés volt? Az a műfaj is szerepeljen, amelyikhez még nincs film. A műfaj azonosítója szerint rendezd! |
| 6. | Melyik **öt film** hozta a legnagyobb bevételt? A kedvezményeket is vedd figyelembe! A címet, az eladott jegyek számát és a bevételt írd ki egész forintra kerekítve! |
| 7. | Melyik **kezdési időpont** vonzotta a legtöbb nézőt vetítésenként? Az időpontot, a vetítések számát és az átlagos nézőszámot írd ki egy tizedesjegyre kerekítve, a legnagyobb átlaggal kezdve! |
| 8. | Kik azok, akik **legalább 25 jegyet** vettek? A nevet, a jegyek számát és azt írd ki, hány forintot takarítottak meg összesen a kedvezményekkel, egész forintra kerekítve! A legtöbb jeggyel kezdd! |
| \* | Szorgalmi: kik látták az **összes művészfilmet**? A nevüket írd ki, az azonosító szerint! A lekérdezés akkor is helyes legyen, ha később újabb művészfilm kerül az adatbázisba, tehát a filmek számát ne írd be kézzel. |

## Segítség

### MariaDB-ben

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Csak az első néhány sor: `SELECT TOP (5) …`, a sorrendet itt is az `ORDER BY` adja meg.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Csak az első néhány sor: az `ORDER BY` után `LIMIT 5`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat**

| held_on | title |
|---|---|
| 2021-03-01 | Dűne |
| 2021-03-05 | A galaxis űrzői |
| 2021-03-06 | Dűne |
| 2021-03-09 | Csillagok között |
| 2021-03-10 | 2001: Űrodüsszeia |
| 2021-03-12 | Csillagok között |
| 2021-03-16 | Avatar |
| 2021-03-28 | Solaris |
| 2021-03-29 | Az ötödik elem |
| 2021-03-31 | Solaris |

**5. feladat**

| genre | films | screenings |
|---|---:|---:|
| Dokumentumfilm | 2 | 10 |
| Űropera | 4 | 31 |
| Művészfilm | 4 | 25 |
| Képregény | 3 | 19 |
| Animációs | 0 | 0 |

**6. feladat**

| title | tickets | income |
|---|---:|---:|
| 2001: Űrodüsszeia | 415 | 337095 |
| Csillagok között | 224 | 236925 |
| Avatar | 220 | 235950 |
| Solaris | 316 | 234515 |
| A kozmosz | 178 | 194350 |

**7. feladat**

| starts_at | screenings | average_guests |
|---|---:|---:|
| 12:00:00 | 25 | 31.2 |
| 20:00:00 | 10 | 28.4 |
| 16:00:00 | 19 | 27.1 |
| 10:00:00 | 31 | 26.3 |

**8. feladat**

| name | tickets | saved |
|---|---:|---:|
| Fodor András | 32 | 7793 |
| Halász Viktor | 28 | 4998 |
| Somogyi Richárd | 27 | 6400 |
| Sándor Krisztián | 26 | 5375 |
| Balázs Flóra | 25 | 3645 |

**Szorgalmi**

| name |
|---|
| Pintér Zoltán |
| Somogyi Richárd |
| Novák György |
| Gál Csenge |

## Forrás

A 2022. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_emelt/e_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók; két filmcím elírását kijavítottuk.
