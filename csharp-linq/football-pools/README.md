# Totóeredmények

**Középhaladó feladat: 1630 fogadási forduló adatai, egy `int` változóba már nem férő összeg, és karakterek számolása LINQ-kal.** Ajánlott idő: 75 perc.

A totóban 14 labdarúgó-mérkőzés eredményét kell eltalálni: `1`, ha a hazai csapat győz, `2`, ha a vendég, és `X`, ha döntetlen lesz. Aki mind a 14-et eltalálja, annak **telitalálata** van. Ez a fájl az 1998 és 2020 közötti fordulók eredményét tartalmazza. Írj programot, amely kideríti, mennyire ritka a telitalálat, és milyen eredmények jönnek ki a leggyakrabban!

## A forrásfájlok

A [`pools.csv`](pools.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Ev;Het;Fordulo;Telitalalat;Nyeremeny;Eredmenyek
2020;18;1;0;0;2X22211X1X11X1
2020;17;1;0;0;2221XX12222121
2020;16;2;0;0;1111XX11X12X1X
```

| oszlop | jelentése | típus |
|---|---|---|
| `Ev`, `Het` | a forduló éve és hete | egész szám |
| `Fordulo` | a héten belül hányadik forduló (1 vagy 2) | egész szám |
| `Telitalalat` | hány telitalálatos szelvény volt | egész szám |
| `Nyeremeny` | **egy** telitalálatos szelvény nyereménye forintban | egész szám |
| `Eredmenyek` | a 14 mérkőzés kimenetele egymás után, szóköz nélkül | szöveg |

A [`ResultAnalyzer.cs`](ResultAnalyzer.cs) egy kész osztály: a konstruktora a 14 karakteres eredménysort kapja, a `HasNoDraw` tulajdonsága megmondja, hogy **nem volt-e benne döntetlen**.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `FootballPoolsCLI`.
- Saját osztály `Round` néven, külön fájlban (`Round.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**. A `ToString()` felülírásával (`override`) a forduló minden adatát írja ki.
- A `ResultAnalyzer.cs` fájlt vedd fel a projektbe, módosítani nem kell.
- Az adatfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Round` osztályt, és olvasd be a fájlt egy `List<Round>` listába! |
| 1. | Hány forduló szerepel a fájlban? |
| 2. | Hány telitalálatos szelvény volt összesen? |
| 3. | Átlagosan mennyit fizettek ki **egy fordulóban** a telitalálatokra? Egy forduló kifizetése a szelvények száma szorozva a nyereménnyel. Azok a fordulók is számítanak, amelyekben nem volt telitalálat. Egész forintra írd ki! |
| 4. | Melyik fordulóban volt a legnagyobb, és melyikben a **legkisebb** nyeremény? A telitalálat nélküli fordulókat hagyd ki! Mindkettő minden adatát írd ki! |
| 5. | Hány olyan forduló volt, amelyben **egyetlen döntetlen sem** született? Használd a kész osztályt! |
| 6. | Melyik három évben volt a legtöbb telitalálat? Írd ki mellé, hány forduló volt abban az évben! |
| 7. | Az összes mérkőzés hány százaléka végződött hazai győzelemmel, vendéggyőzelemmel és döntetlennel? Egy tizedesjegyre írd ki, csökkenő sorrendben! |
| \* | Szorgalmi: előfordult-e, hogy **pontosan ugyanaz** a 14 eredmény jött ki két különböző héten? Írd ki az összes ilyen eredménysort és a dátumokat! |

## Segítség

- **Vigyázz a szorzattal!** Egy forduló kifizetése még elfér egy `int` változóban, az összes forduló összege viszont közel hétmilliárd forint, az már nem. Legyen a kifizetés típusa `long`: `(long)WinnerCount * Prize`.
- Ezres tagolás tizedesek nélkül: `{érték:N0}`.
- **Az összes mérkőzés egyetlen sorozatban:** a `string` karakterek sorozata, ezért `rounds.SelectMany(r => r.Results)` az összes eredményt egymás után adja. Ezt már lehet karakter szerint csoportosítani.
- Százalékszámításnál `100.0`-val szorozz, hogy ne egész osztás legyen.

## Minta a kimenethez

```plaintext
1. feladat: Fordulók száma: 1630
2. feladat: Telitalálatos szelvények: 13718 db
3. feladat: Átlagos kifizetés fordulónként: 4 227 932 Ft
4. feladat: A legnagyobb és a legkisebb nyeremény:
	2013. 8. hét 1. forduló: 1 telitalálat, egyenként 57 145 865 Ft, eredmények: 1X2222X11X1X11
	1999. 7. hét 1. forduló: 954 telitalálat, egyenként 5 403 Ft, eredmények: 1211X1112111X2
5. feladat: Döntetlen nélküli fordulók: 33 db
6. feladat: A három év a legtöbb telitalálattal:
	1999: 1386 db, 52 fordulóban
	2013: 1167 db, 104 fordulóban
	2012: 1053 db, 104 fordulóban
7. feladat: A mérkőzések kimenetele:
	1: 45,3%
	2: 29,4%
	X: 25,2%
Szorgalmi: Kétszer is előforduló eredménysorok:
	1122X1111XX2X2: 1999. 2. hét, 2016. 7. hét
	2X121X112X1X1X: 2012. 14. hét, 2015. 11. hét
	1112121X121112: 1999. 33. hét, 2001. 31. hét
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2020. októberi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. Az adatok az eredeti forráscsomagból valók (eredeti forrásuk a bet.szerencsejatek.hu).
