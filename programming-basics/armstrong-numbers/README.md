# Armstrong-számok nyomában

**Kezdő feladat: különleges számok keresése egymásba ágyazott ciklussal, számjegyekre bontással és saját függvényekkel.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A 153 különleges szám: ha a három számjegyét a harmadik hatványra emeled, és az eredményeket összeadod, visszakapod magát a számot.

1³ + 5³ + 3³ = 1 + 125 + 27 = **153**

Az ilyen számot **Armstrong-számnak** hívják. A kitevő mindig annyi, ahány számjegyű a szám: a négyjegyűeknél a negyedik, az ötjegyűeknél az ötödik hatványt kell venni. Írj programot, amely megkeresi ezeket a számokat!

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `armstrong_numbers.py`.
- A lent megnevezett függvényeket pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg. Ezek ne írjanak ki semmit, csak számoljanak.
- A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- A hatványozáshoz most ne a `**` műveletet használd: írj saját függvényt, amely ciklussal, szorzással számol.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `ArmstrongNumbersCLI`.
- A lent megnevezett metódusokat pontosan ezzel a névvel, paraméterrel és visszatérési típussal írd meg. A metódusok ne írjanak ki semmit, csak számoljanak.
- A program végig **egész számokkal** dolgozzon: a `Math.Pow` helyett írj saját hatványozó metódust, mert az tört számot (`double`) ad vissza.

## Feladatok

| # | feladat |
|---|---|
| 1. | `count_digits(n: int) -> int` (C#-ban: `int CountDigits(int n)`): hány számjegyből áll a pozitív egész szám? |
| 2. | `power(number: int, exponent: int) -> int` (C#-ban: `int Power(int number, int exponent)`): a szám hatványa. A `power(5, 3)` (C#-ban: `Power(5, 3)`) eredménye 125. |
| 3. | `power_sum(n: int) -> int` (C#-ban: `int PowerSum(int n)`): a számjegyek hatványainak összege, a kitevő a számjegyek száma. A `power_sum(153)` (C#-ban: `PowerSum(153)`) eredménye 153, a `power_sum(123)` (C#-ban: `PowerSum(123)`) eredménye 36. |
| 4. | `is_armstrong(n: int) -> bool` (C#-ban: `bool IsArmstrong(int n)`): igaz, ha a szám Armstrong-szám. |
| 5. | Írd ki az összes **háromjegyű** Armstrong-számot, és azt, hogy hány darab van! |
| 6. | Hány Armstrong-szám van az 1, 2, 3, 4 és 5 jegyű számok között? Minden számjegyszámhoz egy sort írj ki, és ne másold le ötször ugyanazt a ciklust! |
| 7. | Kérj be egy 1 és 99999 közötti egész számot (hibás adatnál újra), és írd ki, hány számjegyű, mennyi a hatványok összege, és hogy Armstrong-szám-e! |
| \* | Szorgalmi: a bekért számnál a teljes számolást írd ki: `371 = 3^3 + 7^3 + 1^3 = 27 + 343 + 1`! |

## Segítség

### Pythonban

- Az utolsó számjegy a 10-zel osztás maradéka: `153 % 10` eredménye 3. Az egész osztás levágja az utolsó számjegyet: `153 // 10` eredménye 15. Ezt a két lépést ismételd, amíg a szám 0 nem lesz.
- A 6. feladatnál figyeld meg a határokat: 1–9, 10–99, 100–999. Mindegyik határ az előző tízszerese.

### C#-ban

- Az utolsó számjegy a 10-zel osztás maradéka: `153 % 10` eredménye 3. A maradék nélküli osztás levágja az utolsó számjegyet: `153 / 10` eredménye 15. Ezt a két lépést ismételd, amíg a szám 0 nem lesz.
- A 6. feladatnál figyeld meg a határokat: 1–9, 10–99, 100–999. Mindegyik határ az előző tízszerese.

## Ellenőrizd!

| szám | számjegyek | hatványok összege | Armstrong-szám? |
|---|---|---|---|
| 7 | 1 | 7 | igen |
| 10 | 2 | 1 | nem |
| 123 | 3 | 36 | nem |
| 371 | 3 | 371 | igen |
| 1634 | 4 | 1634 | igen |
| 99999 | 5 | 295245 | nem |

## Minta a kimenethez

```plaintext
Háromjegyű Armstrong-számok:
	153
	370
	371
	407
Összesen 4 db.

1 jegyű (1–9): 9 db
2 jegyű (10–99): 0 db
3 jegyű (100–999): 4 db
4 jegyű (1000–9999): 3 db
5 jegyű (10000–99999): 3 db

Kérek egy pozitív egész számot: 0
1 és 99999 közötti egész számot kérek: 371
A számjegyek száma: 3
A hatványok összege: 371
A(z) 371 Armstrong-szám.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

Az ötlet a 2016. májusi középszintű informatikai alapismeretek érettségi II. összetevőjének 3. A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2016tavasz_kozep/k_infoism_16maj_fl.pdf). A szövegét átírtuk, a feladatot egyszerűsítettük és kiegészítettük.
