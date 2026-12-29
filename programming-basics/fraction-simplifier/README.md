# Törtegyszerűsítő

**Kezdő feladat: tört egyszerűsítése a legnagyobb közös osztóval, ciklussal, maradékos osztással és saját függvényekkel.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

Matekórán a `18/12` helyett `3/2`-t írunk: a számlálót és a nevezőt is elosztjuk a legnagyobb közös osztójukkal, a 6-tal. Írj programot, amely bármilyen törtet egyszerűsít, és ha lehet, vegyes számként is kiírja!

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `fraction_simplifier.py`.
- A számláló **0 vagy pozitív** egész, a nevező **pozitív** egész szám lehet. Hibás adatnál a program szóljon, és kérdezzen újra.
- A lent megnevezett két függvényt pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg.
- A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- Az egész osztás jele a `//`: `84 // 12` eredménye 7. Hibás adatnál az `int()` leállítaná a programot, ezért előbb a `text.isdigit()` hívással nézd meg, csupa számjegy-e a szöveg.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `FractionSimplifierCLI`.
- A számláló **0 vagy pozitív** egész, a nevező **pozitív** egész szám lehet. Hibás adatnál a program szóljon, és kérdezzen újra.
- A lent megnevezett két metódust pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg.

## Így működik az euklideszi algoritmus

A legnagyobb közös osztót több mint kétezer éves módszerrel keressük meg. Oszd el az egyik számot a másikkal, és jegyezd fel a **maradékot**. Ezután a régi osztó lesz az új osztandó, a maradék az új osztó. Ha a maradék 0, kész vagy: az utolsó osztó az eredmény. Ugyanez a 18 és a 12 példáján:

| `a` | `b` | `a % b` |
|---|---|---|
| 18 | 12 | 6 |
| 12 | 6 | 0 |
| **6** | 0 | vége: a legnagyobb közös osztó 6 |

Ha az első szám a kisebb (például 12 és 18), az első lépés egyszerűen megcseréli őket. Próbáld ki papíron, mielőtt programot írsz belőle!

## Feladatok

| # | feladat |
|---|---|
| 1. | `read_number(question: str, minimum: int) -> int` (C#-ban: `int ReadNumber(string question, int min)`): kiírja a kérdést, és addig kér be egész számot, amíg legalább `minimum` (C#-ban: `min`) nagyságút nem kap. Ezt adja vissza. Ezzel kérd be a számlálót és a nevezőt is! |
| 2. | `gcd(a: int, b: int) -> int` (C#-ban: `int Gcd(int a, int b)`): a két szám legnagyobb közös osztója, a fenti algoritmussal. Ez a függvény (C#-ban: metódus) ne írjon ki semmit. |
| 3. | Írd ki a legnagyobb közös osztót és az egyszerűsített törtet: `18/12 = 3/2`! |
| 4. | Ha a tört már nem egyszerűsíthető, ezt írd ki helyette! |
| 5. | Ha az egyszerűsített nevező 1, akkor csak az egész számot írd ki: `84/12 = 7`! |
| 6. | Ha a tört 1-nél nagyobb, és nem egész szám, írd ki vegyes számmal is: `1 egész 1/2`! |
| 7. | A végén kérdezd meg, jöhet-e még egy tört, és `i` válaszra kezdd elölről! |
| \* | Szorgalmi: kérj be két törtet, és írd ki az összegüket egyszerűsítve! A két függvényed (C#-ban: metódusod) ehhez is elég. |

## Ellenőrizd!

| számláló | nevező | legnagyobb közös osztó | egyszerűsítve | vegyes számmal |
|---|---|---|---|---|
| 18 | 12 | 6 | 3/2 | 1 egész 1/2 |
| 12 | 18 | 6 | 2/3 | nincs |
| 7 | 9 | 1 | nem egyszerűsíthető | nincs |
| 20 | 7 | 1 | nem egyszerűsíthető | 2 egész 6/7 |
| 84 | 12 | 12 | 7 | nincs |
| 0 | 5 | 5 | 0 | nincs |
| 1071 | 462 | 21 | 51/22 | 2 egész 7/22 |
| 18 | 0 | a program a nevezőt újra kéri | | |

## Minta a kimenethez

```plaintext
Számláló: 18
Nevező: 0
Egész számot kérek, legalább 1 legyen!
Nevező: 12
A legnagyobb közös osztó: 6
18/12 = 3/2
Vegyes számmal: 1 egész 1/2
Jöhet még egy tört? (i/n) i

Számláló: 7
Nevező: 9
A legnagyobb közös osztó: 1
A 7/9 már nem egyszerűsíthető.
Jöhet még egy tört? (i/n) i

Számláló: 84
Nevező: 12
A legnagyobb közös osztó: 12
84/12 = 7, ez egész szám.
Jöhet még egy tört? (i/n) n

Viszlát!
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

Az ötlet a 2014. májusi középszintű informatikai alapismeretek érettségi II. összetevőjének 3. A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2014tavasz_kozep/k_infoism_14maj_fl.pdf). A szövegét átírtuk, a feladatot egyszerűsítettük és kiegészítettük.
