# Helsinki, 1952

**Középhaladó feladat: a leghíresebb magyar olimpiai szereplés adatai, számolás feltétellel, összegzés és csoportosítás LINQ-kal.** Ajánlott idő: 60 perc.

Az 1952-es helsinki nyári olimpián a magyar csapat annyi aranyérmet nyert, mint előtte és azóta soha. Megkaptad az összes **pontszerző helyezést**, vagyis minden olyan versenyszámot, amelyben magyar sportoló vagy csapat az első hat között végzett. Írj programot, amely kiszámolja, hány érem és hány olimpiai pont jött össze, és melyik sportág adta a legtöbbet!

## A forrásfájl

A [`helsinki.csv`](helsinki.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Helyezes;Letszam;Sportag;Versenyszam
1;1;atlétika;kalapácsvetés
1;1;úszás;400 m gyors
1;1;birkózás;kötöttfogás, légsúly
```

| oszlop | jelentése | típus |
|---|---|---|
| `Helyezes` | az elért helyezés, 1 és 6 között | egész szám |
| `Letszam` | hány sportoló érte el: egyéni számban 1, csapatban több | egész szám |
| `Sportag` | a sportág neve | szöveg |
| `Versenyszam` | a versenyszám neve | szöveg |

Minden helyezés pontot ér:

| helyezés | 1. | 2. | 3. | 4. | 5. | 6. |
|---|---|---|---|---|---|---|
| pont | 7 | 5 | 4 | 3 | 2 | 1 |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `HelsinkiCLI`.
- Saját osztály `Placement` néven, külön fájlban (`Placement.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel.
- A helyezésért járó pontot az osztály **számított tulajdonsága** adja meg.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Placement` osztályt, és olvasd be a fájlt egy `List<Placement>` listába! |
| 1. | Hány pontszerző helyezést értek el a magyarok? |
| 2. | Hány arany-, ezüst- és bronzérmet nyertek, és mennyi ez összesen? |
| 3. | Hány olimpiai pontot szereztek összesen? |
| 4. | Tornában vagy úszásban nyertek több **érmet**? A programod írja ki egész mondatban a választ, akkor is, ha egyenlő lenne! |
| 5. | Melyik pontszerző csapatban volt a legtöbb sportoló? Írd ki a sportágat, a versenyszámot, a helyezést és a létszámot! |
| 6. | **Sportáganként** hány pont jött össze? Pontszám szerint csökkenő sorrendben írd ki, egyenlő pontszámnál ábécérendben! |
| 7. | Melyik sportágban szereztek pontot úgy, hogy **érem nem volt**? |
| \* | Szorgalmi: készítsd el a `points.txt` fájlt a `data` mappába, soronként így: `helyezés;létszám;pont;sportág;versenyszám`! A konzolra írd ki, hány sor került bele. |

## Segítség

- A pontok majdnem szabályosak: az 1. hely kivételével mindig `7 - helyezés`.
- Az „érem” feltétel több feladatban is kell, ezért érdemes ebből is tulajdonságot írni az osztályba, `IsMedal` néven.
- Az ábécérend második szempont: `OrderByDescending(…).ThenBy(…)`.
- A 7. feladat: csoportosíts sportág szerint, és azokat a csoportokat tartsd meg, amelyekben **egyetlen** érem sincs: `!group.Any(…)`.

## Minta a kimenethez

```plaintext
1. feladat: Pontszerző helyezések: 64
2. feladat: Érmek:
	Arany: 16
	Ezüst: 10
	Bronz: 16
	Összesen: 42
3. feladat: Olimpiai pontok: 269
4. feladat: Tornában (8) több érem volt, mint úszásban (7).
5. feladat: A legnagyobb létszámú csapat:
	labdarúgás, férfi csapat, 1. hely, 15 sportoló
6. feladat: Pontok sportáganként:
	úszás: 50 pont
	torna: 48 pont
	vívás: 36 pont
	birkózás: 33 pont
	atlétika: 25 pont
	kajak-kenu: 17 pont
	öttusa: 16 pont
	sportlövészet: 16 pont
	ökölvívás: 11 pont
	labdarúgás: 7 pont
	vízilabda: 7 pont
	kerékpár: 3 pont
7. feladat: Pontszerző, de érem nélküli sportág: kerékpár
Szorgalmi: 64 helyezés a points.txt fájlba írva.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `points.txt` első sora: `1;1;7;atlétika;kalapácsvetés`.

## Forrás

A 2017. májusi középszintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_kozep/k_infoism_17maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. Az adatok az eredeti forráscsomagból valók (eredeti forrásuk a Wikipédia), az ékezeteket pótoltuk.
