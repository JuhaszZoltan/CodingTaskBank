# Pontverseny jegyekből

**Kezdő feladat: egy kis adatfájl beolvasása saját osztályba, saját metódus, összegzés, átlag és maximumkeresés holtversennyel.** Ajánlott idő: 45 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

Egy osztály pontversenyt indított: a félév minden jegye pontot ér. Az ötös 4, a négyes 2, a hármas 1 pont, a kettes nem ér semmit, az egyes viszont 3 pont levonással jár. Tanulónként már összeszámolták, kinek melyik jegyből hány darab van. Írj programot, amely kiszámolja a pontokat, és megnevezi a győztest!

## A forrásfájl

A [`grades.csv`](grades.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
nev;otos;negyes;harmas;kettes;egyes
Barta Levente;12;9;6;3;2
Csonka Réka;21;7;2;0;0
```

| oszlop | jelentése | típus |
|---|---|---|
| `nev` | a tanuló neve | szöveg |
| `otos`, `negyes`, `harmas`, `kettes`, `egyes` | hány ilyen jegye van | egész szám |

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `class_points.py`. Mentsd a `grades.csv` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- Saját osztály `Student` néven, angol nevű attribútumokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt `with open(...)` blokkban, `encoding="utf-8"` megadásával olvasd be egy objektumlistába. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `ClassPointsCLI`.
- A `grades.csv` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Saját osztály `Student` néven, külön fájlban (`Student.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt egy objektumlistába (`List<Student>`) olvasd be. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.
- A mintában tizedespont van; magyar Windowson nálad vessző jelenik meg, ez így jó.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hány tanuló adatait tartalmazza a fájl? |
| 2. | Összesen hány jegyet kapott az osztály? |
| 3. | Írj az osztályba `points() -> int` (C#-ban: `int Points()`) metódust, amely a tanuló pontszámát adja vissza! Írd ki minden tanuló nevét és pontszámát! |
| 4. | Mennyi az osztály átlagos pontszáma? Egy tizedesjegyre írd ki! |
| 5. | Kik teljesítettek az átlag felett? Írd ki a nevüket! |
| 6. | Hány tanulónak nincs egyetlen egyese sem? |
| 7. | Mennyi a legmagasabb pontszám, és ki érte el? Ha többen is elérték, mindegyikük nevét írd ki! |

## Minta a kimenethez

```plaintext
1. feladat: A tanulók száma: 10
2. feladat: Az összes jegy száma: 339
3. feladat: A pontszámok:
    Barta Levente: 66 pont
    Csonka Réka: 100 pont
    Deák Olivér: 35 pont
    Erdei Zsófia: 100 pont
    Fodor Kristóf: 67 pont
    Galambos Nóra: 83 pont
    Hegyi Áron: 5 pont
    Illés Dorina: 77 pont
    Juhos Milán: -27 pont
    Kelemen Fruzsina: 77 pont
4. feladat: Az átlagos pontszám: 58.3
5. feladat: Az átlag felett teljesítettek:
    Barta Levente
    Csonka Réka
    Erdei Zsófia
    Fodor Kristóf
    Galambos Nóra
    Illés Dorina
    Kelemen Fruzsina
6. feladat: Egyes nélkül: 4 tanuló
7. feladat: A legtöbb pont: 100
    Csonka Réka
    Erdei Zsófia
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| fejben kiszámolod Barta Levente pontjait | 12 · 4 + 9 · 2 + 6 · 1 − 2 · 3 = 66 |
| megnézed Juhos Milán pontszámát | −27: a pontszám negatív is lehet |
| a fájlban Csonka Réka egyik ötösét törlöd (`21` helyett `20`) | a 7. feladatban csak Erdei Zsófia neve szerepel, 100 ponttal |

## Forrás

Az ötlet a 2013. májusi középszintű informatikai alapismeretek érettségi 4.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2013tavasz_kozep/k_infoism_13maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
