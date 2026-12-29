# A legkisebb egyedi szám

**Alapvizsga-szintű, gondolkodtatóbb feladat: egy tippelős játék nyertesének megkeresése saját függvényekkel, listákkal és fájlba írással.** Ajánlott idő: 70 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A játék szabálya egyszerű: minden fordulóban mindenki titokban leír egy pozitív egész számot. Az nyer, aki a **legkisebb olyan számot** írta, amelyet rajta kívül **senki más nem választott**. Ha például a tippek 1, 1, 2, 5 és 3, akkor a 2 nyer, mert az 1 kétszer is szerepel. Ha minden szám többször fordul elő, a fordulónak nincs nyertese.

Egy baráti társaság nyolc fordulót játszott. Írj programot, amely megkeresi a nyerteseket!

## A forrásfájl

A [`tips.csv`](tips.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, utána minden sor egy játékos. Az első pár sor:

```csv
nev;1. kör;2. kör;3. kör;4. kör;5. kör;6. kör;7. kör;8. kör
Andor;3;1;1;2;6;1;3;2
Bea;2;1;3;1;2;4;3;5
```

| oszlop | jelentése | típus |
|---|---|---|
| `nev` | a játékos neve | szöveg |
| `1. kör` … `8. kör` | a játékos tippje az adott fordulóban | pozitív egész szám |

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `lowest_unique_number.py`. Mentsd a `tips.csv` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- Saját osztály `Player` néven, angol nevű attribútumokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt `with open(...)` blokkban, `encoding="utf-8"` megadásával olvasd be egy objektumlistába. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- A tippeket az objektum egy **listában** tárolja. A fordulók számát a program a beolvasott adatokból állapítsa meg.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `LowestUniqueNumberCLI`.
- A `tips.csv` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. A program által írt fájl is ide kerüljön.
- Saját osztály `Player` néven, külön fájlban (`Player.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt egy objektumlistába (`List<Player>`) olvasd be. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- A tippeket az objektum egy **listában** tárolja. A fordulók számát a program a beolvasott adatokból állapítsa meg.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hány játékos vett részt a játékban? |
| 2. | Hány fordulót játszottak? |
| 3. | Volt-e olyan játékos, aki az **első** fordulóban az 1-es számot írta le? A választ egész mondatban írd ki! |
| 4. | Melyik volt az egész játék legnagyobb tippje, ki írta, és hányadik fordulóban? |
| 5. | Kérj be egy fordulót! Ha a felhasználó nem létező fordulót ad meg, kérdezz újra! Írd ki, ki mit tippelt benne! |
| 6. | Írj `lowest_unique(tips: list[int]) -> int` (C#-ban: `int LowestUnique(List<int> tips)`) függvényt (C#-ban: metódust), amely egy forduló tippjeiből visszaadja a legkisebb egyedi számot, vagy 0-t, ha nincs ilyen! A segítségével írd ki az 5. feladatban megadott forduló nyertesét és a nyertes tippet, vagy azt, hogy nincs nyertes! |
| 7. | Írd a `winners.txt` fájlba minden forduló eredményét! Egy sor: `forduló;nyertes tipp;név`. Ha nincs nyertes, a tipp helyére 0, a név helyére kötőjel (`-`) kerüljön! |

## Minta a kimenethez

```plaintext
1. feladat: A játékosok száma: 8
2. feladat: A fordulók száma: 8
3. feladat: Az első fordulóban nem volt egyes tipp.
4. feladat: A legnagyobb tipp: 15 (Huba, 8. forduló)
5. feladat: Forduló (1-8): «9»
    Nincs ilyen forduló!
5. feladat: Forduló (1-8): «6»
    Andor: 1
    Bea: 4
    Csilla: 2
    Dénes: 7
    Emma: 1
    Ferkó: 12
    Gréta: 2
    Huba: 4
6. feladat: A forduló nyertese: Dénes, a nyertes tipp: 7
7. feladat: A nyertesek a winners.txt fájlba kerültek.
```

A `«…»` közötti részt a felhasználó gépelte be. A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A `winners.txt` tartalma:

```plaintext
1;4;Ferkó
2;0;-
3;4;Emma
4;1;Bea
5;6;Andor
6;7;Dénes
7;4;Gréta
8;5;Bea
```

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| az 5. feladatnál `2` a válasz | nincs nyertes: minden szám kétszer szerepel |
| az 5. feladatnál `öt`, majd `4` a válasz | a program újra kérdez, aztán Bea nyer az 1-es tippel |
| meghívod: `lowest_unique([1, 1, 2, 5, 3])` (C#-ban: `LowestUnique([1, 1, 2, 5, 3])`) | 2 |
| meghívod: `lowest_unique([7])` (C#-ban: `LowestUnique([7])`) | 7 |

> **Tipp:** bontsd részekre. Előbb írj függvényt arra, hányszor szerepel egy szám egy listában, és csak utána keresd a legkisebbet azok közül, amelyek egyszer szerepelnek.

## Forrás

Az ötlet a 2017. októberi középszintű informatika ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_kozep/k_infoism_17okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
