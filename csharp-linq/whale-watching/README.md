# Bálnales

**Középhaladó feladat: napló beolvasása saját osztályba, időpontok átszámítása saját metódussal, egyszerű LINQ-lekérdezések és új fájl készítése.** Ajánlott idő: 60 perc.

Egy északi kikötőből egész nap járnak ki a bálnaleső hajók. Ha a kapitányok állatokat látnak, bejegyzik a közös naplóba az időpontot, az állatok számát és a fajt. Ugyanazt a csapatot többször is láthatják, a napló tehát nem az állatok számát, hanem az észleléseket mutatja. Írj programot, amely feldolgozza egy nap bejegyzéseit!

## A forrásfájl

A [`sightings.csv`](sightings.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, a bejegyzések **időrendben** követik egymást. Az eleje:

```csv
Ora;Perc;Darab;Faj
6;12;2;csukabálna
6;40;1;hosszúszárnyú bálna
6;58;14;fehérorrú delfin
```

| oszlop | jelentése | típus |
|---|---|---|
| `Ora` | az időpont órája | egész szám |
| `Perc` | az időpont perce | egész szám |
| `Darab` | hány állatot láttak egyszerre | egész szám |
| `Faj` | az állatok faja | szöveg |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `WhaleWatchCLI`.
- Saját osztály `Sighting` néven, külön fájlban (`Sighting.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. Az új fájl is ide kerüljön.
- A lekérdezéseket LINQ metódusokkal készítsd el. Ha azokat még nem tanultad, ciklussal is mindegyik megoldható. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Sighting` osztályt, és olvasd be a fájl tartalmát egy `List<Sighting>` listába! |
| 1. | Hány bejegyzés van a naplóban? |
| 2. | Hány bejegyzés készült délelőtt, vagyis 12:00 előtt? |
| 3. | Volt-e olyan bejegyzés, amelyben **pontosan 5** állat szerepel? A választ egész mondatban írd ki! |
| 4. | Hány különböző fajt láttak? Írd ki a nevüket is, ábécérendben! |
| 5. | Kérd be egy faj nevét, és írd ki, összesen hány állat szerepel a bejegyzéseiben! Ha a faj nincs a naplóban, írd ki, hogy aznap nem látták! |
| 6. | Írj `int ToMinutes(int hour, int minute)` metódust, amely megmondja, hány perc telt el éjfél óta! Ezzel számítsd ki, hány perc telt el az első és az utolsó bejegyzés között! |
| 7. | Melyik fajból szerepel összesen a legtöbb állat, és mennyi? |
| 8. | Készíts `minutes.csv` néven új fájlt! Az első sora legyen `Perc;Darab;Faj`, alatta minden bejegyzés egy sor, az időpont helyén az éjfél óta eltelt percekkel! |

## Segítség

- A különböző értékeket a `Select` és utána a `Distinct` adja meg.
- Eldöntéshez az `Any` való: `sightings.Any(s => …)` igaz, ha legalább egy elemre teljesül a feltétel.
- A 7. feladathoz csoportosíts faj szerint (`GroupBy`), és keresd meg azt a csoportot, amelyben a legnagyobb az összeg. Csoportosítás nélkül: a 4. feladat fajain végigmenve mindegyikhez számold ki az összeget.

## Minta a kimenethez

Az 5. feladatnál a `kardszárnyú delfin` nevet írtuk be:

```plaintext
1. feladat: Bejegyzések száma: 32
2. feladat: Délelőtti bejegyzések: 17
3. feladat: Nem volt olyan bejegyzés, amelyben pontosan 5 állat szerepel.
4. feladat: 5 fajt láttak: barna delfin, csukabálna, fehérorrú delfin, hosszúszárnyú bálna, kardszárnyú delfin
5. feladat: Melyik fajra vagy kíváncsi? kardszárnyú delfin
	kardszárnyú delfin: a bejegyzésekben összesen 27 állat
6. feladat: Az első és az utolsó bejegyzés között 701 perc telt el.
7. feladat: A legtöbb állat: fehérorrú delfin (73)
8. feladat: A minutes.csv fájl elkészült.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az 5. feladatnál a `narvál` nevet beírva azt kell kapnod, hogy ezt a fajt aznap nem látták. A `minutes.csv` 33 sorból áll, a második sora `372;2;csukabálna`.

## Forrás

Az ötlet a 2019. októberi középszintű informatika ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_kozep/k_infoism_19okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
