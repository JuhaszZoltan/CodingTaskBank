# Királynők a sakktáblán

**Haladó feladat: egy rekurzív keresés kiegészítése, amely minden szabályos elhelyezést megtalál.** Ajánlott idő: 75 perc.

A sakkban a királynő vízszintesen, függőlegesen és átlósan is bármilyen messzire üthet. El lehet-e helyezni egy tábla **minden sorában** egy-egy királynőt úgy, hogy egyik se üsse a másikat? A 8×8-as táblára ez a híres nyolckirálynő-probléma. A keresés nehezebb része már kész, a te dolgod, hogy a program lássa is, melyik mező biztonságos.

## A félkész osztály

A [`QueenPuzzle.cs`](QueenPuzzle.cs) egy osztály, amelyből két metódus törzse hiányzik.

| tag | állapota | mit csinál |
|---|---|---|
| `QueenPuzzle(int rows, int columns)` | kész | létrehozza az üres táblát, a sorok és az oszlopok száma eltérhet |
| `PlaceQueen(int row, int column)` | kész | királynőt tesz egy mezőre |
| `PrintBoard()` | **te írod** | kiírja a táblát: `1` a királynő, `0` az üres mező |
| `IsSafe(int row, int column)` | **te írod** | megmondja, szabad-e az adott mező |
| `FindSolutions(int row)` | kész | az adott sortól lefelé az összes megoldást megkeresi és kiírja |
| `SolutionCount` | kész | hány megoldást talált |

A `FindSolutions` soronként halad. Az aktuális sor minden olyan oszlopába, amelyet az `IsSafe` szabadnak mond, letesz egy királynőt, majd **meghívja saját magát** a következő sorra. Ha az a rész kész, felveszi a királynőt, és a következő oszloppal próbálkozik. A sorokat és az oszlopokat 0-tól számozzuk.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `QueensCLI`.
- A `QueenPuzzle.cs` fájlt vedd fel a projektbe, és egészítsd ki. A kész metódusokat az 1–4. feladathoz ne módosítsd.
- Minden kiírás a feladat sorszámával kezdődjön, és a program tetszőleges méretű táblával működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Vedd fel a projektbe a félkész osztályt, és olvasd végig a `FindSolutions` metódust! Rajzold le papíron, mit csinál egy 3×3-as táblán az első néhány lépésben. |
| 1. | Írd meg a `PrintBoard()` metódust! Próbaként hozz létre egy 8×8-as táblát, tegyél királynőt a 0. sor 3. oszlopába, és írd ki! |
| 2. | Írd meg az `IsSafe()` metódust! Mivel a program fentről lefelé halad, elég a mező **fölötti** sorokat vizsgálni, három irányban: egyenesen felfelé, átlósan balra felfelé és átlósan jobbra felfelé. Próbáld ki az előző táblán: melyik oszlopok szabadok a 2. sorban? |
| 3. | Kérd be a sorok és az oszlopok számát! Ha a válasz nem egész szám, vagy nem nagyobb nullánál, ismételd meg a kérdést! |
| 4. | Keresd meg és írd ki a megadott méretű tábla összes megoldását, a végén a számukat! Ha nincs egy sem, a `Nincs megoldás!` szöveg jelenjen meg. |
| \* | Szorgalmi: hány megoldás van az 1×1-es, 2×2-es, … 10×10-es táblán? Csak a számokat írd ki! Ehhez az osztályt is módosítanod kell, mert a `FindSolutions` most minden táblát kiír. |

## Segítség

- **A három irányhoz egy ciklus is elég.** Ha `d` sorral mész feljebb, ezeket a mezőket kell megnézned:

| irány | mező |
|---|---|
| egyenesen fel | `[row - d, column]` |
| átlósan balra fel | `[row - d, column - d]` |
| átlósan jobbra fel | `[row - d, column + d]` |

- Átlósan haladva az oszlop kifuthat a tábláról, ezt a mező vizsgálata **előtt** ellenőrizd.
- **Szám bekérése biztonságosan:** `int.TryParse(Console.ReadLine(), out number)`. Hamisat ad, ha a szöveg nem egész szám, és nem áll le a program.
- A bekérés kétszer kell, sorra és oszlopra: írj hozzá metódust, amely a kérdést kapja paraméterben.
- Ha a 4. feladat semmilyen táblára nem talál megoldást, az `IsSafe` még az eredeti `return false` sorral tér vissza.

## Minta a kimenethez

```plaintext
1. feladat: A próbatábla:
	0 0 0 1 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
	0 0 0 0 0 0 0 0 
2. feladat: A 2. sor szabad oszlopai: 0, 2, 4, 6, 7
3. feladat: A tábla mérete:
	Sorok száma: 4
	Oszlopok száma: 0
	Oszlopok száma: öt
	Oszlopok száma: 4
4. feladat: A megoldások:
	1. megoldás:
	0 1 0 0 
	0 0 0 1 
	1 0 0 0 
	0 0 1 0 
	2. megoldás:
	0 0 1 0 
	1 0 0 0 
	0 0 0 1 
	0 1 0 0 
	Összesen: 2
Szorgalmi: A megoldások száma n×n-es táblán:
	 1×1: 1
	 2×2: 0
	 3×3: 0
	 4×4: 2
	 5×5: 10
	 6×6: 4
	 7×7: 40
	 8×8: 92
	 9×9: 352
	10×10: 724
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

Más méretekkel is próbáld ki:

| sorok | oszlopok | megoldások |
|---|---|---|
| 3 | 4 | 4 |
| 4 | 3 | nincs |
| 4 | 5 | 12 |
| 5 | 6 | 40 |
| 8 | 8 | 92 |

## Forrás

A 2024. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_emelt/e_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. Külön adatfájl nem tartozik hozzá.
