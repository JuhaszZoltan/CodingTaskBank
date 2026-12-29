# A Mohos-hegység barlangjai

**Középhaladó feladat: pontosvesszős fájl beolvasása saját osztályba, majd az első LINQ-lekérdezések: darabszám, átlag, szűrés, legnagyobb elem.** Ajánlott idő: 60 perc.

A (kitalált) Mohos-hegységben húsz ismert barlang van. Van, amelyikbe bárki bemehet, van, amelyikbe csak túravezetővel, és van, amelyik zárva van a látogatók előtt. A turistaközpont egy fájlban tartja nyilván őket. Írj programot, amely válaszol a látogatók leggyakoribb kérdéseire!

## A forrásfájl

A [`caves.csv`](caves.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az eleje:

```csv
Nev;Telepules;Hossz_m;Melyseg_m;Latogatas
Visszhang-barlang;Kőrisvölgy;2350;84;vezetővel
Hármas-lyuk;Szurdokalja;145;22;szabadon
Kristálykamra;Vízfő;870;131;zárt
```

| oszlop | jelentése | típus |
|---|---|---|
| `Nev` | a barlang neve | szöveg |
| `Telepules` | a legközelebbi település: `Kőrisvölgy`, `Szurdokalja` vagy `Vízfő` | szöveg |
| `Hossz_m` | a járatok hossza méterben | egész szám |
| `Melyseg_m` | a barlang mélysége méterben | egész szám |
| `Latogatas` | `szabadon`, `vezetővel` vagy `zárt` | szöveg |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `CavesCLI`.
- Saját osztály `Cave` néven, külön fájlban (`Cave.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket LINQ metódusokkal készítsd el. Ha azokat még nem tanultad, ciklussal is mindegyik megoldható. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Cave` osztályt! Legyen benne egy csak olvasható `LengthKm` tulajdonság is, amely a hosszt **kilométerben**, valós számként adja meg. A `ToString()` felülírása (`override`) a barlang minden adatát írja ki. Olvasd be a fájlt egy `List<Cave>` listába! |
| 1. | Hány barlang szerepel a fájlban? |
| 2. | Mennyi a **Vízfő** melletti barlangok átlagos mélysége két tizedesjegyre kerekítve? |
| 3. | Melyik a leghosszabb barlang? Írd ki minden adatát! |
| 4. | Írd ki az **1 km-nél hosszabb, szabadon látogatható** barlangok nevét és hosszát, név szerint ábécérendben! |
| 5. | Kérd be a látogatás módját (például `vezetővel`), és írd ki, melyik a legmélyebb ilyen barlang, és milyen mély! Ha a beírt szöveghez nem tartozik barlang, írd ki, hogy nincs ilyen! |
| 6. | Hány barlang tartozik az egyes látogatási módokhoz? |
| \* | Szorgalmi: írd ki a vezetővel látogatható barlangok nevét és települését a `data` mappába, `vezetovel.txt` nevű fájlba, soronként `név;település` alakban! |

## Segítség

- A fejlécet kétféleképpen hagyhatod ki: `StreamReader` esetén egy külön `ReadLine()` hívással, `File.ReadAllLines` esetén a `Skip(1)` metódussal.
- A legnagyobb **érték** a `Max`, a legnagyobb értékű **elem** a `MaxBy` metódussal kérhető le. Ha a sorozat üres, a `MaxBy` eredménye `null`.
- A 6. feladat egy `GroupBy` hívással is megoldható, de három `Count` hívás is jó.

## Minta a kimenethez

Az 5. feladatnál a `vezetővel` szót írtuk be:

```plaintext
1. feladat: Barlangok száma: 20
2. feladat: A vízfői barlangok átlagos mélysége: 73,57 m
3. feladat: A leghosszabb barlang:
	Kettős-víznyelő (Kőrisvölgy), hossza 4,12 km, mélysége 203 m, látogatás: zárt
4. feladat: Szabadon látogatható, 1 km-nél hosszabb barlangok:
	Kovácsműhely-barlang (1,06 km)
	Szélfútta-barlang (1,43 km)
5. feladat: Milyen látogatású barlangot keresel? vezetővel
	A legmélyebb: Visszhang-barlang, 84 m
6. feladat: Barlangok száma a látogatás módja szerint:
	szabadon: 8 db
	zárt: 7 db
	vezetővel: 5 db
Szorgalmi: 5 barlang került a vezetovel.txt fájlba.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Ha az 5. feladatnál azt írod be, hogy `szabadon`, a legmélyebb a Szélfútta-barlang (33 m), ha azt, hogy `hajóval`, akkor nincs ilyen barlang.

## Forrás

Az ötlet a 2024. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
