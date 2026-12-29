# Sportfesztivál

**Alapvizsga-szintű feladat: soronként több szám tárolása listában, egymásba ágyazott ciklusok, ellenőrzött bekérés és maximumkeresés.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

Egy város tíznapos sportfesztivált rendezett **július 3. és 12. között**. A szervezők sportáganként feljegyezték, melyik napon hány döntőt tartottak. Írj programot, amely az adatokból statisztikát készít!

## A forrásfájl

A [`finals.csv`](finals.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc: a `sportag` után a fesztivál napjai állnak. Az első pár sor:

```csv
sportag;3;4;5;6;7;8;9;10;11;12
Asztalitenisz;0;0;1;0;0;0;0;1;2;0
Atlétika;0;0;0;4;5;0;3;6;5;2
```

| oszlop | jelentése | típus |
|---|---|---|
| `sportag` | a sportág neve | szöveg |
| `3`, `4`, … `12` | hány döntő volt az adott napon | egész szám |

Például asztaliteniszből július 5-én és 10-én egy-egy, 11-én két döntőt rendeztek, a többi napon egyet sem.

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `sports_festival.py`. Mentsd a `finals.csv` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- Saját osztály `Sport` néven, angol nevű attribútumokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt `with open(...)` blokkban, `encoding="utf-8"` megadásával olvasd be egy objektumlistába. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- A napi darabszámokat az objektum egy **listában** tárolja. Az első nap (3) és az utolsó nap (12) legyen konstans.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `SportsFestivalCLI`.
- A `finals.csv` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Saját osztály `Sport` néven, külön fájlban (`Sport.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt egy objektumlistába (`List<Sport>`) olvasd be. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- A napi darabszámokat az objektum egy **listában** tárolja. Az első nap (3) és az utolsó nap (12) legyen konstans.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hány sportág szerepelt a fesztiválon? |
| 2. | Összesen hány döntőt rendeztek? Írj az osztályba `total() -> int` (C#-ban: `int Total()`) metódust, amely egy sportág döntőinek számát adja vissza, és használd fel! |
| 3. | Hány **napon** volt döntő atlétikából? |
| 4. | Kérj be egy sportágat, és írd ki, összesen hány döntője volt! A kis- és a nagybetű ne számítson. Ha nincs ilyen, írd ki: `Nincs ilyen sportág.` |
| 5. | Kérj be egy napot! Ha a felhasználó nem 3 és 12 közötti egész számot ad meg, kérdezz újra! Írd ki, hány döntő volt azon a napon összesen, és sorold fel az érintett sportágakat a döntőik számával! |
| 6. | Melyik napon volt a legtöbb döntő, és hány? Ha több ilyen nap is volt, a legkorábbit írd ki! |
| 7. | Melyik napokon nem volt egyetlen döntő sem? Ha nem volt ilyen nap, azt is írd ki! |

## Minta a kimenethez

```plaintext
1. feladat: A sportágak száma: 9
2. feladat: Az összes döntő száma: 92
3. feladat: Atlétikából 6 napon volt döntő.
4. feladat: Sportág: «úszás»
    A döntők száma: 24
5. feladat: Nap (3-12): «13»
    Ezen a napon nem volt fesztivál!
5. feladat: Nap (3-12): «6»
    Július 6.: 13 döntő
    - Atlétika: 4
    - Cselgáncs: 3
    - Íjászat: 1
    - Úszás: 5
6. feladat: A legtöbb döntő: július 6. (13 döntő)
7. feladat: Pihenőnap (nem volt döntő):
    július 8.
```

A `«…»` közötti részt a felhasználó gépelte be. A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| az 5. feladatnál előbb `2`, majd `hat`, végül `3` a válasz | a program kétszer újra kérdez, aztán: 8 döntő, íjászat 1, tájfutás 2, úszás 5 |
| az 5. feladatnál `12` a válasz | 9 döntő: az utolsó nap is megadható |
| az 5. feladatnál `8` a válasz | 0 döntő, sportág nélkül |
| a 4. feladatnál `golf` a válasz | `Nincs ilyen sportág.` |

> **Tipp:** ha a napok listában vannak, július 3. a 0. indexű elem. Mennyit kell levonni a napból, hogy az indexet kapd?

## Forrás

Az ötlet a 2014. májusi középszintű informatikai alapismeretek érettségi 4.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2014tavasz_kozep/k_infoism_14maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
