# Super Bowl-döntők

**Vizsgaszintű feladat: összetett mezők szétbontása, római számok, csoportosítás, halmazművelet és egy új fájl futó számlálókkal.** Ajánlott idő: 90 perc.

A Super Bowl az amerikai futball bajnoki döntője, évente egyszer rendezik meg, és hagyományosan **római számmal** sorszámozzák. A fájlban az első 55 döntő adatai vannak, 1967-től 2021-ig. Írj programot, amely összesíti őket, és egy új, könnyebben feldolgozható fájlt készít belőlük!

## A forrásfájlok

A [`super-bowl.csv`](super-bowl.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Sorszam;Datum;Gyoztes;Eredmeny;Vesztes;Stadion;VarosAllam;Nezoszam
I.;1967.01.15.;Green Bay Packers;35-10;Kansas City Chiefs;Los Angeles Memorial Coliseum;Los Angeles, Kalifornia;61946
II.;1968.01.14.;Green Bay Packers;33-14;Oakland Raiders;Orange Bowl;Miami, Florida;75546
III.;1969.01.12.;New York Jets;16-7;Baltimore Colts;Orange Bowl;Miami, Florida;75389
```

| oszlop | jelentése | példa |
|---|---|---|
| `Sorszam` | a döntő sorszáma római számmal, a végén ponttal | `XIV.` |
| `Datum` | a döntő napja | `1980.01.20.` |
| `Gyoztes`, `Vesztes` | a két csapat neve | `Pittsburgh Steelers` |
| `Eredmeny` | a győztes és a vesztes pontjai, kötőjellel | `31-19` |
| `Stadion` | a stadion akkori neve | `Rose Bowl` |
| `VarosAllam` | a város és az állam, vesszővel és szóközzel elválasztva | `Pasadena, Kalifornia` |
| `Nezoszam` | a nézők száma | `103985` |

A csapatok azon a néven szerepelnek, ahogyan akkor hívták őket.

A [`RomanNumber.cs`](RomanNumber.cs) egy kész osztály: a konstruktora a római számot kapja (a végén ponttal vagy anélkül), a `Value` tulajdonsága az értékét adja meg egész számként.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `SuperBowlCLI`.
- Saját osztály `Final` néven, külön fájlban (`Final.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**. A két pontszám, a város és az állam **külön tulajdonság** legyen, a dátum `DateOnly`, a sorszám `RomanNumber` típusú.
- A `RomanNumber.cs` fájlt vedd fel a projektbe, módosítani nem kell.
- Az adatfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Final` osztályt, és olvasd be a fájlt egy `List<Final>` listába! |
| 1. | Hány döntő szerepel a fájlban? |
| 2. | Átlagosan hány ponttal nyert a győztes? Egy tizedesjegyre írd ki! |
| 3. | Melyik döntőt látta a legtöbb néző a helyszínen? Írd ki a sorszámát **arab számmal**, a dátumot, mindkét csapatot a pontjaival, a stadiont, a várost, az államot és a nézőszámot! |
| 4. | Melyik csapatok nyertek legalább **négyszer**? Győzelmek szerint csökkenő sorrendben, azon belül ábécérendben írd ki! |
| 5. | Melyik három **állam** rendezte a legtöbb döntőt? |
| 6. | Melyik csapatok játszottak döntőt úgy, hogy a fájl szerint **még egyet sem nyertek meg**? Ábécérendben írd ki! |
| 7. | Készítsd el a `super-bowl-new.csv` fájlt! Soronként: `sorszám arab számmal;dátum;győztes;eredmény;vesztes;nézőszám`. Mindkét csapat neve után zárójelben álljon, **hányadik döntőjét** játszotta akkor, akár megnyerte, akár elveszítette. |
| \* | Szorgalmi: melyik két csapat találkozott **egynél többször** a döntőben? Írd ki a párosításokat és a döntők sorszámát! Mindegy, hogy melyik nyert. |

## Segítség

- Az összetett mezőket a konstruktor darabolja tovább: az eredményt a `-`, a helyszínt a `", "` jelnél.
- **6. feladat:** a vesztesek közül vedd ki azokat, akik a győztesek között is szerepelnek: `Except()`. Az ismétlődéseket is eltünteti.
- **7. feladat:** az `i` indexű döntőnél az első `i + 1` döntőt kell nézned (`Take(i + 1)`), és megszámolni, hányban játszott a csapat. A fájl időrendben van.
- **Szorgalmi:** az „A–B” és a „B–A” ugyanaz a párosítás. Ha a két nevet csoportosítás előtt ábécérendbe teszed, a két alak egyforma lesz.

## Minta a kimenethez

```plaintext
1. feladat: Döntők száma: 55
2. feladat: Átlagos pontkülönbség: 14,1
3. feladat: A legtöbb néző előtt játszott döntő:
	Sorszám, dátum: 14., 1980. 01. 20.
	Győztes: Pittsburgh Steelers, szerzett pontok: 31
	Vesztes: Los Angeles Rams, szerzett pontok: 19
	Helyszín: Rose Bowl, Pasadena, Kalifornia
	Nézőszám: 103 985
4. feladat: Legalább négyszer győztek:
	New England Patriots: 6
	Pittsburgh Steelers: 6
	Dallas Cowboys: 5
	San Francisco 49ers: 5
	Green Bay Packers: 4
	New York Giants: 4
5. feladat: A három leggyakoribb rendező állam:
	Florida: 17 döntő
	Kalifornia: 12 döntő
	Louisiana: 10 döntő
6. feladat: Döntős volt, de még nem győzött (9 csapat):
	Arizona Cardinals, Atlanta Falcons, Buffalo Bills, Carolina Panthers, Cincinnati Bengals, Los Angeles Rams, Minnesota Vikings, San Diego Chargers, Tennessee Titans
7. feladat: 55 döntő a super-bowl-new.csv fájlba írva.
Szorgalmi: Többször is megismételt párosítás:
	Dallas Cowboys – Pittsburgh Steelers: 10., 13., 30. döntő
	Buffalo Bills – Dallas Cowboys: 27., 28. döntő
	Cincinnati Bengals – San Francisco 49ers: 16., 23. döntő
	Miami Dolphins – Washington Redskins: 7., 17. döntő
	New England Patriots – New York Giants: 42., 46. döntő
	New England Patriots – Philadelphia Eagles: 39., 52. döntő
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `super-bowl-new.csv` utolsó sora: `55.;2021.02.07.;Tampa Bay Buccaneers (2);31-9;Kansas City Chiefs (4);24835`.

## Forrás

A 2022. májusi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. Az adatok az eredeti forráscsomagból valók (eredeti forrásuk a Wikipédia).
