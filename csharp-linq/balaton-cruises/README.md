# Tópart Hajózás

**Vizsgaszintű feladat pontosvesszős fájllal: beolvasás saját osztályba, majd LINQ-lekérdezések, három csoportosítással (`GroupBy`).** Ajánlott idő: 60 perc.

A **Tópart Hajózás** a 2026-os szezonban öt balatoni kikötőből indított sétahajó-járatokat. A társaság vezetője tudni szeretné, hány járat indult, hány utas utazott, melyik kikötő volt a legforgalmasabb, és melyik kapitány vitte a leghosszabb utat. Írj programot, amely megválaszolja a kérdéseit!

## A forrásfájl

A [`cruises.csv`](cruises.csv) **pontosvesszővel** (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
Datum;Jarat;Kikoto;Tav_km;Ido_perc;Utasok;Kapitany
2026-05-02;Szezonnyitó sétahajó;Siófok;12.5;50;46;Révész Ákos
2026-05-06;Füredi öbölkör;Balatonfüred;9.8;40;84;Füredi Lilla
2026-05-09;Keszthelyi öbölkör;Keszthely;11.4;40;67;Vízi Nóra
```

| oszlop | jelentése | típus |
|---|---|---|
| `Datum` | a járat napja (`ÉÉÉÉ-HH-NN`) | dátum |
| `Jarat` | a járat neve | szöveg |
| `Kikoto` | az indulás kikötője: `Siófok`, `Balatonfüred`, `Keszthely`, `Fonyód` vagy `Badacsony` | szöveg |
| `Tav_km` | a járat hossza kilométerben, **a tizedesjel pont** | valós szám |
| `Ido_perc` | a menetidő percben | egész szám |
| `Utasok` | az utasok száma | egész szám |
| `Kapitany` | a kapitány neve | szöveg |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `BalatonCruisesCLI`.
- Saját osztály `Cruise` néven, külön fájlban (`Cruise.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel; a `ToString()` felülírásával (`override`) a járat minden adatát írja ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Cruise` osztályt, és olvasd be a fájl tartalmát egy `List<Cruise>` listába! A beolvasás a `Program.cs`-ben három sor legyen: a darabolás a `Cruise` konstruktorában történjen. |
| 1. | Hány járatot indított a társaság? |
| 2. | Összesen hány utas utazott a járatokon? |
| 3. | Melyik járaton volt a legtöbb utas? Írd ki a járat minden adatát! |
| 4. | Mennyi a járatok átlagos hossza két tizedesjegyre kerekítve? |
| 5. | Volt-e olyan járat, amely **180 percnél tovább** tartott? A választ egész mondatban írd ki! |
| 6. | Írd ki a **legalább 30 km**-es járatok nevét és hosszát, hossz szerint csökkenő sorrendben! |
| 7. | **Kikötőnként** hány járat indult? Darabszám szerint csökkenő sorrendben írd ki, egyenlő darabszámnál a kikötő neve szerint ábécérendben! |
| 8. | **Kikötőnként** hány utas utazott összesen? Az utasok száma szerint csökkenő sorrendben írd ki! |
| 9. | **Kapitányonként** melyik volt a leghosszabb járat? Írd ki a kapitány nevét, a járat nevét és hosszát, a kapitány neve szerint ábécérendben! |
| \* | Szorgalmi: írd ki a `Fonyód` kikötőből indult járatokat a `data` mappába, `fonyod.txt` nevű fájlba, soronként így: `név;dátum;utasszám`! A konzolra írd ki, hány járat került a fájlba. |

## Minta a kimenethez

```plaintext
1. feladat: Járatok száma: 32 db
2. feladat: Összes utas: 2174 fő
3. feladat: A legtöbb utast szállító járat:
	Annabál-hajó (Balatonfüred), 2026.07.01., 26,4 km, 100 perc, 148 utas, kapitány: Halász Kornél
4. feladat: Az átlagos táv: 19,04 km
5. feladat: Nem volt olyan járat, amely 180 percnél tovább tartott.
6. feladat: A legalább 30 km-es járatok:
	Regattakísérő hajó: 44,8 km
	Nyugati medence körút: 41,5 km
	Kis-Balaton-néző: 36,7 km
	Vitorlásnéző járat: 33,6 km
	Déli parti panoráma: 30,0 km
7. feladat: Kikötőnként a járatok száma:
	Siófok: 9 db
	Balatonfüred: 8 db
	Fonyód: 6 db
	Keszthely: 6 db
	Badacsony: 3 db
8. feladat: Kikötőnként az utasok száma:
	Balatonfüred: 686 fő
	Siófok: 639 fő
	Keszthely: 376 fő
	Fonyód: 306 fő
	Badacsony: 167 fő
9. feladat: Kapitányonként a leghosszabb járat:
	Füredi Lilla: Vitorlásnéző járat (33,6 km)
	Hajós Emese: Regattakísérő hajó (44,8 km)
	Halász Kornél: Kis-Balaton-néző (36,7 km)
	Révész Ákos: Bazaltorgona-járat (27,9 km)
	Vízi Nóra: Nyugati medence körút (41,5 km)
Szorgalmi: 6 járat adata a fonyod.txt fájlba írva.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `fonyod.txt` első sora: `Fonyódi panorámajárat;2026.05.20.;41 fő`.
