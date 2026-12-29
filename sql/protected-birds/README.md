# Védett madarak

**Középhaladó feladat: Magyarország védett madárfajai három egymásra épülő táblában, hiányzó (`NULL`) adatokkal.** Ajánlott idő: 60 perc.

> MariaDB-ben, T-SQL-ben (SQL Server) és SQLite-ban is megoldhatod. Ami rendszerenként eltér, külön szerepel.

Magyarországon több mint háromszáz madárfaj védett. A biológusok a fajokat családokba, a családokat rendekbe sorolják. Minden fajnak természetvédelmi értéke van, ezer forintban. A túzoké például 1000, vagyis egymillió forint.

## A forrásfájl

### MariaDB-ben

A [`protected-birds.mariadb.sql`](protected-birds.mariadb.sql) `UTF-8` kódolású szkript: létrehozza a `protected_birds` adatbázist, benne a táblákat, és feltölti őket. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### T-SQL-ben

A [`protected-birds.tsql.sql`](protected-birds.tsql.sql) `UTF-8` kódolású szkript: létrehozza a `protected_birds` adatbázist, benne a táblákat, és feltölti őket. LocalDB-n is fut. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

### SQLite-ban

SQLite-ban egy fájl egy adatbázis. Hozz létre egy üres `protected_birds.db` fájlt, nyisd meg, és futtasd benne az `UTF-8` kódolású [`protected-birds.sqlite.sql`](protected-birds.sqlite.sql) szkriptet: létrehozza és feltölti a táblákat. Ha valamit elrontasz, futtasd le újra: mindig a kiinduló állapotot állítja vissza.

## Az adatbázis

**`orders_of_birds`**: a rendek (18 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a rend magyar neve |
| `latin_name` | a rend latin neve |

**`families`**: a családok (62 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a család magyar neve |
| `latin_name` | a család latin neve |
| `order_id` | a rend azonosítója, idegen kulcs az `orders_of_birds` táblára |

**`species`**: a védett fajok (352 sor)

| oszlop | jelentése |
|---|---|
| `id` | azonosító, elsődleges kulcs |
| `name` | a faj magyar neve |
| `latin_name` | a faj latin neve |
| `family_id` | a család azonosítója, idegen kulcs a `families` táblára |
| `value_thousand` | a természetvédelmi érték **ezer forintban** |
| `protected_since` | a védetté nyilvánítás éve, vagy `NULL`, ha nem ismert |

Az értékek az érettségi évének állapotát tükrözik, azóta változhattak.

## Követelmények

- Az utasításaidat gyűjtsd egy `solutions.sql` fájlba, mindegyik előtt megjegyzésben a feladat számával (`-- 3. feladat`).
- A lekérdezések csak a kért oszlopokat adják vissza, a mintában látható oszlopnevekkel, és más adatokkal is jó eredményt adjanak.
- A 2. feladat megváltoztatja az adatokat: a minták a módosítás **utáni** állapotot mutatják.
- A tizedesjegyek száma és a logikai érték kiírása (1 vagy `true`) programonként eltérhet, ez nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Futtasd le a forrásfájlt, és ellenőrizd, hogy minden sor betöltődött-e! A sorok számát a táblák leírásánál találod. |
| 2. | A terekcankó értéke tévesen 15. Javítsd ki **25**-re! |
| 3. | Mely fajoknál **nem ismert** a védetté nyilvánítás éve? A nevüket írd ki, a faj azonosítója szerint rendezve! |
| 4. | **Évenként** hány fajt nyilvánítottak védetté 1990 után? Az évet és a fajok számát írd ki, időrendben! |
| 5. | Mely fajok értéke **500 000 forintnál nagyobb**? A faj, a család és a rend magyar nevét írd ki, a faj azonosítója szerint rendezve! |
| 6. | **Rendenként** hány család és hány faj szerepel az adatbázisban? Csak a **legalább tíz fajt** tartalmazó rendek kellenek, a legtöbb fajjal kezdve! |
| 7. | Mennyi a fajok átlagos értéke **családonként**, egész **forintra** kerekítve? Csak a legalább **tíz fajt** tartalmazó családok kellenek, a legnagyobb átlaggal kezdve! |
| \* | Szorgalmi: mely **családok** nem egyetlen fajból állnak, de minden fajuk értéke azonos, és ez az érték legalább 100 000 forint? A család nevét, a fajok számát és az értéket írd ki ezer forintban, a család azonosítója szerint! |

## Segítség

### MariaDB-ben

- Az egész számok átlaga tizedestört: `AVG(x)`.

### T-SQL-ben

- Egész számok átlaga is egész szám lesz, a törtrész elvész. Előbb szorozd meg: `AVG(1.0 * x)`.
- Ékezetes szöveg elé `N` kell: `N'Győr'`. Nélküle az `ő` és az `ű` elromolhat.

### SQLite-ban

- Az egész számok átlaga tizedestört: `AVG(x)`.

## Minta a kimenethez

**2. feladat:** az utasítás 1 sort érint.

**3. feladat** (13 sorból az első 5)

| name |
|---|
| szikipacsirta |
| vándor partfutó |
| európai lappantyú |
| rövidkarmú fakúsz |
| hegyi fakúsz |

**4. feladat**

| protected_since | species |
|---:|---:|
| 1993 | 10 |
| 1996 | 5 |
| 2001 | 10 |
| 2008 | 2 |
| 2012 | 9 |

**5. feladat**

| species | family | bird_order |
|---|---|---|
| csíkosfejű nádiposzáta | Óvilági poszátafélék | Verébalakúak |
| kis lilik | Récefélék | Lúdnyakúak |
| parlagi sas | Vágómadárfélék | Sólyomalakúak |
| békászó sas | Vágómadárfélék | Sólyomalakúak |
| vörösnyakú lúd | Récefélék | Lúdnyakúak |
| széki lile | Lilefélék | Lilealakúak |
| kígyászölyv | Vágómadárfélék | Sólyomalakúak |
| kerecsensólyom | Sólyomfélék | Sólyomalakúak |
| rétisas | Vágómadárfélék | Sólyomalakúak |
| vékonycsőrű póling | Szalonkafélék | Lilealakúak |
| túzok | Túzokfélék | Túzokalakúak |

**6. feladat**

| bird_order | families | species |
|---|---:|---:|
| Verébalakúak | 24 | 134 |
| Lilealakúak | 10 | 76 |
| Sólyomalakúak | 3 | 37 |
| Lúdnyakúak | 1 | 32 |
| Gólyaalakúak | 4 | 14 |
| Bagolyalakúak | 2 | 12 |

**7. feladat**

| family | average_value |
|---|---:|
| Vágómadárfélék | 366346 |
| Sólyomfélék | 310000 |
| Lilefélék | 163636 |
| Récefélék | 160938 |
| Bagolyfélék | 127273 |
| Szalonkafélék | 117500 |
| Sármányfélék | 72917 |
| Óvilági poszátafélék | 64655 |
| Rigófélék | 55952 |
| Sirályfélék | 35714 |
| Pintyfélék | 25000 |

**Szorgalmi**

| family | species | value_thousand |
|---|---:|---:|
| Gulipánfélék | 2 | 250 |
| Íbiszfélék | 2 | 500 |
| Székicsérfélék | 2 | 500 |

## Forrás

A 2022. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, az adatbázist három rendszerre írtuk át. Az adatok az eredeti forráscsomagból valók.
