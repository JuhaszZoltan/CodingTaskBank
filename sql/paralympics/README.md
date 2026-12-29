# Magyar érmek a paralimpiákon

**Középhaladó feladat: a magyar paralimpiai érmek öt táblában, adatjavítással, éremtáblázattal és feltételes összegzéssel.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A paralimpiát mozgássérült, látássérült és értelmi sérült sportolók versenyeként rendezik, 1960 óta négyévente. Az adatbázis a magyar sportolók összes érmét tartalmazza 2020-ig. Van benne néhány hiba is: ezeket javítsd ki, mielőtt éremtáblázatot készítesz!

## A forrásfájl

### MariaDB-ben

A [`paralympics.mariadb.sql`](paralympics.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `paralympics` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`paralympics.tsql.sql`](paralympics.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `paralympics` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `paralympics.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`paralympics.sqlite.sql`](paralympics.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`games`**: a paralimpiák időrendben (16 sor)

| oszlop | jelentése |
|---|---|
| `id` | hányadik paralimpia, elsődleges kulcs |
| `year` | az év |
| `city` | a rendező város |
| `country` | a rendező ország |

**`sports`**: a sportágak (11 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a sportág neve |

**`events`**: a versenyszámok (38 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a versenyszám neve |
| `sport_id` | a sportág azonosítója, idegen kulcs a `sports` táblára |

**`athletes`**: az érmesek; csapatnál a tagok neve egy sorban, vesszővel elválasztva (75 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a versenyző vagy a csapat tagjainak neve |

**`medals`**: az érmek (160 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `game_id` | a paralimpia azonosítója, idegen kulcs a `games` táblára |
| `athlete_id` | az érmes azonosítója, idegen kulcs az `athletes` táblára |
| `event_id` | a versenyszám azonosítója, idegen kulcs az `events` táblára |
| `place` | a helyezés: 1, 2 vagy 3 |

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2., a 3. és a 4. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Vedd fel a következő játékokat: **2024, Párizs, Franciaország**! Az azonosítót az adatbázis adja. |
| 3. | Ugyanaz a sportág két néven szerepel: `Kajak` és `Kajak-kenu`. A `Kajak` versenyszámát sorold át a `Kajak-kenu` alá! |
| 4. | Töröld azokat a sportágakat, amelyekhez **egyetlen versenyszám sem** tartozik! |
| 5. | Melyek voltak a **2000 utáni** paralimpiák? Az évet és a várost írd ki, a legutóbbival kezdve! |
| 6. | **Sportáganként** hány magyar érem született? A sportágat és az érmek számát írd ki, a legtöbbel kezdve, azonos számnál a sportág azonosítója szerint! |
| 7. | Kik nyertek **csapatban** aranyérmet? Az évet, a csapat tagjait és a versenyszámot írd ki, az év szerint rendezve! A csapatokat a névben lévő vesszőről ismered fel. |
| 8. | Készíts **éremtáblázatot**: évenként hány arany-, ezüst- és bronzérem született? Csak azok a paralimpiák kellenek, amelyeken volt magyar érem, időrendben! |
| \* | Szorgalmi: kik nyertek érmet **legalább három különböző** paralimpián? A nevüket, a paralimpiák számát, valamint az első és az utolsó érmük évét írd ki, a legtöbb paralimpiával kezdve, azonos számnál az azonosító szerint! |

## Segítség

### MariaDB-ben

- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.

### T-SQL-ben

- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Feltételes megszámolás: `SUM(CASE WHEN feltétel THEN 1 ELSE 0 END)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat:** az utasítás 1 sort érint.

**4. feladat:** az utasítás 2 sort érint.

**5. feladat**

| year | city |
|---:|---|
| 2024 | Párizs |
| 2020 | Tokió |
| 2016 | Rio de Janeiro |
| 2012 | London |
| 2008 | Peking |
| 2004 | Athén |

**6. feladat**

| sport | medals |
|---|---:|
| Úszás | 86 |
| Kerekesszékes vívás | 27 |
| Atlétika | 21 |
| Asztalitenisz | 13 |
| Judo | 5 |
| Kajak-kenu | 3 |
| Erőemelés | 3 |
| Sportlövészet | 1 |
| Boccia | 1 |

**7. feladat**

| year | team | event |
|---:|---|---|
| 1984 | Jeszenszky Attila, Pálinkás László, Stettner Ferenc, Tory György | 4×50 méter vegyes, csapat |
| 1996 | Engelhardt Katalin, Járomi Mónika, Ráczkó Gitta, Zámbó Diána | 4×50 méter vegyes, csapat |
| 2000 | Májer Gábor, Rácz János, Sánta Krisztián, Szedő Tibor | 4×50 méter vegyes, csapat |

**8. feladat**

| year | gold | silver | bronze |
|---:|---:|---:|---:|
| 1972 | 0 | 0 | 1 |
| 1976 | 1 | 0 | 1 |
| 1984 | 13 | 13 | 2 |
| 1988 | 0 | 5 | 7 |
| 1992 | 4 | 3 | 4 |
| 1996 | 5 | 2 | 3 |
| 2000 | 4 | 5 | 14 |
| 2004 | 1 | 8 | 10 |
| 2008 | 1 | 0 | 5 |
| 2012 | 2 | 6 | 6 |
| 2016 | 1 | 8 | 9 |
| 2020 | 7 | 5 | 4 |

**Szorgalmi**

| athlete | games | first_year | last_year |
|---|---:|---:|---:|
| Vereczkei Zsolt | 7 | 1992 | 2016 |
| Szekeres Pál | 5 | 1992 | 2008 |
| Engelhardt Katalin | 4 | 1992 | 2004 |
| Krajnyák Zsuzsanna | 4 | 2000 | 2016 |
| Becsey János | 3 | 1988 | 2000 |
| Osváth Richárd | 3 | 2012 | 2020 |
| Pálos Péter | 3 | 2012 | 2020 |
| Ráczkó Gitta | 3 | 1996 | 2008 |
| Sors Tamás | 3 | 2008 | 2016 |

## Forrás

A 2023. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_kozep/k_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
