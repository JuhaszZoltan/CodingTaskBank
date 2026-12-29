# Bakancs Túraklub

**Vizsgaszintű feladat: egy CSV-fájl beolvasása saját osztályba, majd LINQ-lekérdezések, három csoportosítással (`GroupBy`).** Ajánlott idő: 60 perc.

A **Bakancs Túraklub** 2026-ban harminc vezetett túrát szervezett öt hegységben. A klub vezetője tudni szeretné, hány túra volt, hányan jöttek el, melyik hegységbe mentek a legtöbbször, és melyik túravezető vezette a leghosszabb utat. Írj programot, amely megválaszolja a kérdéseit!

## A forrásfájl

A [`tours.csv`](tours.csv) vesszővel (`,`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
Nev,Hegyseg,Datum,Tav_km,Szint_m,Letszam,Vezeto
Tavaszköszöntő a Drégelyvárhoz,Börzsöny,2026-03-07,7.4,280,14,Bakos Csenge
Hollókő várához,Cserhát,2026-03-14,10.0,440,22,Bakos Csenge
Kékes-tető,Mátra,2026-03-21,13.8,790,27,Fehér Márton
```

| oszlop | jelentése | típus |
|---|---|---|
| `Nev` | a túra neve | szöveg |
| `Hegyseg` | `Börzsöny`, `Cserhát`, `Mátra`, `Bükk` vagy `Pilis` | szöveg |
| `Datum` | a túra napja (`ÉÉÉÉ-HH-NN`) | dátum |
| `Tav_km` | a túra hossza kilométerben, **a tizedesjel pont** | valós szám |
| `Szint_m` | a szintemelkedés méterben | egész szám |
| `Letszam` | a résztvevők száma (a túravezető nélkül) | egész szám |
| `Vezeto` | a túravezető neve | szöveg |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `HikingToursCLI`.
- Saját osztály `Tour` néven, külön fájlban (`Tour.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel; a `ToString()` felülírásával (`override`) a túra minden adatát írja ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Tour` osztályt, és olvasd be a fájl tartalmát egy `List<Tour>` listába! A beolvasás a `Program.cs`-ben három sor legyen: a darabolás a `Tour` konstruktorában történjen. |
| 1. | Hány túrát szervezett a klub? |
| 2. | Összesen hány résztvevő volt a túrákon? |
| 3. | Melyik volt a leghosszabb túra? Írd ki a túra minden adatát! |
| 4. | Mennyi a túrák átlagos hossza két tizedesjegyre kerekítve? |
| 5. | Volt-e olyan túra, amelyen **30 főnél többen** vettek részt? A választ egész mondatban írd ki! |
| 6. | Írd ki a **legfeljebb 10 km**-es túrák nevét és hosszát, hossz szerint növekvő sorrendben! |
| 7. | **Hegységenként** hány túra volt? Darabszám szerint csökkenő sorrendben írd ki, egyenlő darabszámnál a hegység neve szerint ábécérendben! |
| 8. | **Hegységenként** hány résztvevő volt összesen? A résztvevők száma szerint csökkenő sorrendben írd ki! |
| 9. | **Túravezetőnként** melyik volt a leghosszabb túra? Írd ki a túravezető nevét, a túra nevét és hosszát, a túravezető neve szerint ábécérendben! |
| \* | Szorgalmi: írd ki a `Cserhát` túráit a `data` mappába, `cserhat.txt` nevű fájlba, soronként így: `dátum;név;hossz`! A konzolra írd ki, hány túra került a fájlba. |

## Minta a kimenethez

```plaintext
1. feladat: Túrák száma: 30 db
2. feladat: Összes résztvevő: 507 fő
3. feladat: A leghosszabb túra:
	Börzsöny-gerinc (Börzsöny), 2026.07.04., 24,0 km, 900 m szint, 7 fő, túravezető: Bakos Csenge
4. feladat: Az átlagos táv: 13,40 km
5. feladat: Nem volt olyan túra, amelyen 30 főnél többen vettek részt.
6. feladat: A legfeljebb 10 km-es túrák:
	Kálvária-domb: 6,5 km
	Tavaszköszöntő a Drégelyvárhoz: 7,4 km
	Szandai vár: 8,6 km
	Csörgő-patak: 8,9 km
	Királyréti erdei kör: 9,5 km
	Szalajka-völgy: 9,9 km
	Hollókő várához: 10,0 km
7. feladat: Hegységenként a túrák száma:
	Börzsöny: 8 db
	Cserhát: 7 db
	Bükk: 6 db
	Mátra: 6 db
	Pilis: 3 db
8. feladat: Hegységenként a résztvevők száma:
	Börzsöny: 126 fő
	Mátra: 119 fő
	Cserhát: 114 fő
	Bükk: 103 fő
	Pilis: 45 fő
9. feladat: Túravezetőnként a leghosszabb túra:
	Bakos Csenge: Börzsöny-gerinc (24,0 km)
	Fehér Márton: Bükki-fennsík (22,3 km)
	Ligeti Anna: Mátrai csúcsok köre (20,4 km)
	Somogyi Zsolt: Őserdő (19,6 km)
	Vadász Ildikó: Csóványos-csúcstúra (18,5 km)
Szorgalmi: 7 túra adata a cserhat.txt fájlba írva.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `cserhat.txt` első sora: `2026.03.14.;Hollókő várához;10,0 km`.
