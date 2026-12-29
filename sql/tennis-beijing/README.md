# A pekingi tenisztorna

**Haladó feladat: kilenc év tenisztornái, ahol a mérkőzések két idegen kulccsal is a játékosok táblájára mutatnak.** Ajánlott idő: 75 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

A pekingi női tenisztorna minden ősszel a világ legjobbjait vonzza. Az adatbázisban a 2010 és 2018 közötti kilenc torna főtáblájának mérkőzései vannak. Egy mérkőzésnek két résztvevője van, ezért a `matches` tábla kétszer is a `players` táblára hivatkozik.

## A forrásfájl

### MariaDB-ben

A [`tennis-beijing.mariadb.sql`](tennis-beijing.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `tennis_beijing` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`tennis-beijing.tsql.sql`](tennis-beijing.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `tennis_beijing` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `tennis_beijing.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`tennis-beijing.sqlite.sql`](tennis-beijing.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`players`**: a játékosok (173 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a játékos neve |
| `country` | az ország hárombetűs kódja |

**`matches`**: a mérkőzések (533 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `played_on` | a mérkőzés napja |
| `starts_at` | a kezdés időpontja (nem pekingi idő szerint) |
| `round` | a forduló kódja, lásd lent |
| `player1_id` | az első játékos azonosítója, idegen kulcs a `players` táblára |
| `player2_id` | a második játékos azonosítója, idegen kulcs a `players` táblára |
| `sets1` | az első játékos nyert játszmái |
| `sets2` | a második játékos nyert játszmái |

A fordulók kódja: `d` a döntő, `d2` az elődöntő, `d4` a negyeddöntő, `d8` a nyolcaddöntő, `d16` és `d32` az első két kör. Ha valaki **visszalépett**, a játszmáinak száma **-1**, és az ellenfele jut tovább. A győztes így mindig az, akinél a nagyobb szám áll. Négy mérkőzésnél 0:0 szerepel, ezek eredményét nem ismerjük.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | Hány mérkőzés dőlt el **visszalépéssel**? |
| 3. | **Fordulónként** hány mérkőzést játszottak, mikor volt a legkorábbi és a legkésőbbi kezdés? A legtöbb mérkőzéssel kezdd! |
| 4. | Mely országokból jött **legalább nyolc** játékos? Az ország kódját és a játékosok számát írd ki, a legtöbbel kezdve! |
| 5. | Kik játszották a **döntőket**? A dátumot, a két játékos nevét és a játszmák számát írd ki, időrendben! A `players` táblát kétszer kell összekapcsolnod, két különböző rövid névvel. |
| 6. | A nyolcaddöntőktől kezdve (`d8`, `d4`, `d2` és `d`) mikor találkozott két **azonos országbeli** játékos? A dátumot, az országot és a két nevet írd ki, időrendben! |
| 7. | **Évente** a mérkőzések hány százaléka dőlt el két sima játszmában (2:0 vagy 0:2)? Az évet, a mérkőzések számát és a százalékot írd ki egy tizedesjegyre kerekítve, időrendben! |
| 8. | Kik nyerték meg a tornát? Az évet, a **győztes** és a **vesztes** nevét írd ki, időrendben! |
| \* | Szorgalmi: ki **nyerte a legtöbb mérkőzést** a kilenc év alatt? A nevet, az országot és a győzelmek számát írd ki, a legtöbbel kezdve! Azok kellenek, akiknek legalább 13 győzelmük van; azonos számnál a játékos azonosítója szerint rendezz! Egy játékos lehetett az első és a második helyen is. |

## Segítség

### MariaDB-ben

- Év a dátumból: `YEAR(d)`.
- Két egész szám hányadosa tizedestört: `7 / 2` eredménye 3,5.

### T-SQL-ben

- Év a dátumból: `YEAR(d)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

### SQLite-ban

- Év a dátumból: `CAST(strftime('%Y', d) AS INTEGER)`.
- Két egész szám hányadosa egész: `7 / 2` eredménye 3. Tizedestörthöz: `7 * 1.0 / 2`.

## Minta a kimenethez

**2. feladat**

| walkovers |
|---:|
| 8 |

**3. feladat**

| round | matches | earliest | latest |
|---|---:|---|---|
| d32 | 254 | 06:10:00 | 17:05:00 |
| d16 | 144 | 06:00:00 | 16:00:00 |
| d8 | 72 | 05:00:00 | 16:05:00 |
| d4 | 36 | 06:10:00 | 17:05:00 |
| d2 | 18 | 08:40:00 | 13:40:00 |
| d | 9 | 10:10:00 | 13:40:00 |

**4. feladat**

| country | players |
|---|---:|
| USA | 19 |
| CHN | 17 |
| RUS | 15 |
| CZE | 10 |
| GER | 9 |
| ESP | 8 |

**5. feladat**

| played_on | player1 | player2 | sets1 | sets2 |
|---|---|---|---:|---:|
| 2010-10-11 | Wozniacki C. | Zvonareva V. | 2 | 1 |
| 2011-10-09 | Radwanska A. | Petkovic A. | 2 | 1 |
| 2012-10-07 | Azarenka V. | Sharapova M. | 2 | 0 |
| 2013-10-06 | Williams S. | Jankovic J. | 2 | 0 |
| 2014-10-05 | Kvitova P. | Sharapova M. | 1 | 2 |
| 2015-10-11 | Muguruza G. | Bacsinszky T. | 2 | 0 |
| 2016-10-09 | Radwanska A. | Konta J. | 2 | 0 |
| 2017-10-08 | Garcia C. | Halep S. | 2 | 0 |
| 2018-10-07 | Sevastova A. | Wozniacki C. | 0 | 2 |

**6. feladat**

| played_on | country | player1 | player2 |
|---|---|---|---|
| 2010-10-06 | RUS | Kirilenko M. | Zvonareva V. |
| 2012-10-04 | CHN | Li N. | Peng S. |
| 2014-10-03 | RUS | Kuznetsova S. | Sharapova M. |
| 2017-10-05 | FRA | Cornet A. | Garcia C. |
| 2017-10-06 | CZE | Strycova B. | Kvitova P. |

**7. feladat**

| year | matches | straight_percent |
|---:|---:|---:|
| 2010 | 59 | 66.1 |
| 2011 | 59 | 61.0 |
| 2012 | 59 | 69.5 |
| 2013 | 59 | 69.5 |
| 2014 | 59 | 62.7 |
| 2015 | 59 | 49.2 |
| 2016 | 59 | 67.8 |
| 2017 | 60 | 76.7 |
| 2018 | 60 | 73.3 |

**8. feladat**

| year | winner | loser |
|---:|---|---|
| 2010 | Wozniacki C. | Zvonareva V. |
| 2011 | Radwanska A. | Petkovic A. |
| 2012 | Azarenka V. | Sharapova M. |
| 2013 | Williams S. | Jankovic J. |
| 2014 | Sharapova M. | Kvitova P. |
| 2015 | Muguruza G. | Bacsinszky T. |
| 2016 | Radwanska A. | Konta J. |
| 2017 | Garcia C. | Halep S. |
| 2018 | Wozniacki C. | Sevastova A. |

**Szorgalmi**

| name | country | wins |
|---|---|---:|
| Radwanska A. | POL | 24 |
| Wozniacki C. | DEN | 24 |
| Ivanovic A. | SRB | 17 |
| Kvitova P. | CZE | 16 |
| Kerber A. | GER | 15 |
| Sharapova M. | RUS | 14 |
| Petkovic A. | GER | 13 |

> A szorgalmi feladatnál előbb gyűjtsd egy oszlopba a győztesek azonosítóit: az egyik lekérdezés az első, a másik a második játékos győzelmeit adja, a kettőt `UNION ALL` fűzi össze.

## Forrás

A 2019. októberi emelt szintű informatika ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_emelt/e_infoism_19okt_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
