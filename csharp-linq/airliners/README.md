# Utasszállító repülőgépek

**Középhaladó feladat: repülőgéptípusok adatai, szöveges tartományból kiolvasott szám, csoportosítás évtized és sebesség szerint LINQ-kal.** Ajánlott idő: 60 perc.

1950 és 1990 között váltotta le a légcsavaros gépeket a sugárhajtás, ekkor született a Boeing 747 és a Concorde is. Ebben a fájlban a korszak harminckét ismert utasszállítója szerepel. Írj programot, amely kiszámolja, melyik fért el a legtöbb utassal, melyik évtizedben született a legtöbb típus, és milyen gyorsak voltak!

## A forrásfájlok

Az [`airliners.csv`](airliners.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Tipus;Ev;Utas;Szemelyzet;Sebesseg_kmh;Tomeg_kg;Fesztav_m
Airbus A300;1972;220-336;3;911;142000;44,84
Airbus A310;1982;218;2;950;150000;43,89
Airbus A320;1987;150-179;2;950;66000;33,91
```

| oszlop | jelentése | típus |
|---|---|---|
| `Tipus` | a repülőgéptípus neve, a gyártóval kezdődik | szöveg |
| `Ev` | az első repülés éve | egész szám |
| `Utas` | a szállítható utasok száma, vagy egy tartomány, például `220-336` | szöveg |
| `Szemelyzet` | a személyzet létszáma, ez is lehet tartomány | szöveg |
| `Sebesseg_kmh` | az utazósebesség km/h-ban | egész szám |
| `Tomeg_kg` | a felszállótömeg kilogrammban | egész szám |
| `Fesztav_m` | a szárnyfesztáv méterben, **a tizedesjel vessző** | valós szám |

A [`SpeedCategory.cs`](SpeedCategory.cs) egy kész osztály. A konstruktora az utazósebességet kapja, a `Name` tulajdonsága megadja a sebességkategória nevét, az `AllNames` tömb pedig mind a négy kategória nevét tartalmazza.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `AirlinersCLI`.
- Saját osztály `Airliner` néven, külön fájlban (`Airliner.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A sebességkategória nevét is ő kérje el a kész osztálytól.
- A `SpeedCategory.cs` fájlt vedd fel a projektbe, módosítani nem kell.
- Az adatfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el az `Airliner` osztályt, és olvasd be a fájlt egy `List<Airliner>` listába! |
| 1. | Hány repülőgéptípus szerepel a fájlban? |
| 2. | Hány típust gyártott a **Boeing**? |
| 3. | Melyik típus szállította a **legtöbb utast**? Tartománynál a felső határ számít. Írd ki a nevét, az első repülése évét, az utasok számát úgy, ahogy a fájlban áll, a személyzetet és az utazósebességet! |
| 4. | Mennyi az utazósebességek átlaga? Egy tizedesjegyre írd ki! |
| 5. | **Évtizedenként** hány típus repült először, és melyik volt közülük a legnehezebb? |
| 6. | **Sebességkategóriánként** hány típus van? Az a kategória is jelenjen meg, amelyikbe egy sem tartozik! |
| \* | Szorgalmi: készítsd el az `airliners-new.csv` fájlt fejléccel! Az utasok és a személyzet száma helyén csak a felső határ álljon, a tömeg egész **tonnában**, a fesztáv egész **lábban** szerepeljen (1 méter = 3,2808 láb). A többi adat változatlan. |

## Segítség

- **Tartomány felső határa:** a `Split('-')` egy elemet ad, ha nincs benne kötőjel, és kettőt, ha van. Mindkét esetben az **utolsó** elem kell: `[^1]`.
- **Évtized az évből:** egész osztással `year / 10 * 10`, az 1969-ből így 1960 lesz. Erre lehet csoportosítani.
- A 6. feladatban ne a gépek csoportosításából indulj ki, mert abban az üres kategória nem szerepel. Az `AllNames` tömbön menj végig!

## Minta a kimenethez

```plaintext
1. feladat: Repülőgéptípusok száma: 32
2. feladat: Boeing típusok száma: 4
3. feladat: A legtöbb utast szállító típus:
	Boeing 747, első repülés: 1969
	420-516 utas, 3 fős személyzet, 955 km/h
4. feladat: Az utazósebességek átlaga: 852,7 km/h
5. feladat: Típusok évtizedenként:
	1950–1959: 5 típus, a legnehezebb: McDonnell Douglas DC-8
	1960–1969: 15 típus, a legnehezebb: Boeing 747
	1970–1979: 7 típus, a legnehezebb: Iljusin Il-86
	1980–1989: 5 típus, a legnehezebb: Airbus A310
6. feladat: Típusok sebességkategóriánként:
	alacsony sebességű: 8 típus
	szubszonikus: 22 típus
	transzszonikus: nincs ilyen típus
	szuperszonikus: 2 típus
Szorgalmi: 32 típus az airliners-new.csv fájlba írva.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az `airliners-new.csv` második sora: `Airbus A300;1972;336;3;911;142;147`.

## Forrás

A 2023. májusi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_kozep/k_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. Az adatok az eredeti forráscsomagból valók (eredeti forrásuk a Magyar Elektronikus Könyvtár), hét típusnál az első repülés évét javítottuk.
