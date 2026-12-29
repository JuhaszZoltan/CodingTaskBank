# Gyertyaműhely

**Alapvizsga-szintű feladat: egy félkész program befejezése, az osztály kiegészítése, összegzés egy adott napig és fájlba írás.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

Egy kézműves műhelyben háromféle gyertya készül: mécses, oszlopgyertya és illatgyertya. A műhely vezetője naponta felírja, melyikből hány darab készült el, és hányat adtak el. Valaki már elkezdte a feldolgozó programot, de félbehagyta. Fejezd be!

## A kapott fájlok

A [`workshop.csv`](workshop.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, utána minden sor egy nap. Az első pár sor:

```csv
nap;mecses_keszult;mecses_eladva;oszlop_keszult;oszlop_eladva;illat_keszult;illat_eladva
1;10;0;4;0;3;0
2;8;6;3;2;2;1
```

| oszlop | jelentése | típus |
|---|---|---|
| `nap` | a nap sorszáma, 1-től | egész szám |
| `mecses_keszult`, `mecses_eladva` | hány mécses készült, illetve kelt el | egész szám |
| `oszlop_keszult`, `oszlop_eladva` | ugyanez oszlopgyertyából | egész szám |
| `illat_keszult`, `illat_eladva` | ugyanez illatgyertyából | egész szám |

### Pythonban

A [`candle_workshop.py`](candle_workshop.py) a félkész program. Lefut, és ezt írja ki, de az eredmény **még hibás**, mert csak a mécsesekkel számol:

```plaintext
1. feladat: Az összes bevétel: 41600 Ft
```

Az árak a program elején, konstansokban vannak.

### C#-ban

A [`Program.cs`](Program.cs) és a [`Day.cs`](Day.cs) a félkész program. Lefut, és ezt írja ki, de az eredmény **még hibás**, mert csak a mécsesekkel számol:

```plaintext
1. feladat: Az összes bevétel: 41600 Ft
```

Az árak a `Day` osztályban, konstansokban vannak.

## Követelmények

### Pythonban

- **Python 3.15.** A kapott programot egészítsd ki, ne írj helyette újat. A két fájl maradjon egy mappában.
- A meglévő neveket, a `read_days()` függvényt és a kód stílusát tartsd meg. Az új részekben is legyen típusjelölés (*type hint*).
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `CandleWorkshopCLI`. A kapott [`Program.cs`](Program.cs) kerüljön a régi helyére, mellé a [`Day.cs`](Day.cs), a `workshop.csv` pedig a projekt `data` mappájába.
- A kapott programot egészítsd ki, ne írj helyette újat. A meglévő neveket, a `ReadDays` metódust és a kód stílusát tartsd meg. A hiányzó négy adathoz előbb vegyél fel egy-egy tulajdonságot az osztályba, a konstruktor pedig ezeket is töltse fel.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

## Feladatok

| # | feladat |
|---|---|
| 0. | Olvasd végig a kapott programot, és futtasd le! |
| 1. | Egészítsd ki a `Day` osztály konstruktorát a hiányzó négy attribútummal (C#-ban: tulajdonsággal), az `income()` (C#-ban: `Income()`) metódust pedig úgy, hogy mindhárom gyertyafajta bevételét összeadja! |
| 2. | Írj a `Day` osztályba `made() -> int` (C#-ban: `int Made()`) metódust, amely megadja, hány gyertya készült aznap! Írd ki, összesen hány gyertya készült! |
| 3. | Melyik volt az első olyan nap, amikor egyetlen gyertya sem készült? Ha nem volt ilyen, írd ki: `Minden nap készült gyertya.` |
| 4. | Kérj be egy napot! Ha a felhasználó nem létező napot ad meg, kérdezz újra! Írd ki, melyik gyertyából hány darab volt készleten a nap végén! A műhely az első nap reggelén üres raktárral indult. |
| 5. | Melyik gyertyafajta mennyi bevételt hozott összesen, és melyik hozta a legtöbbet? |
| 6. | Írd a `good_days.txt` fájlba azokat a napokat, amelyeken a bevétel **legalább 20 000 Ft** volt! Egy sor: `nap;bevétel`. A képernyőre írd ki, hány nap került a fájlba! |

## Minta a kimenethez

```plaintext
1. feladat: Az összes bevétel: 177100 Ft
2. feladat: Az elkészült gyertyák száma: 141
3. feladat: Az első nap, amikor nem készült gyertya: 5.
4. feladat: Nap (1-12): «0»
    Nincs ilyen nap!
4. feladat: Nap (1-12): «6»
    Készlet a nap végén (6. nap):
    mécses: 12, oszlopgyertya: 6, illatgyertya: 5
5. feladat: Bevétel fajtánként:
    mécses: 41600 Ft
    oszlopgyertya: 62700 Ft
    illatgyertya: 72800 Ft
    A legtöbbet hozta: illatgyertya
6. feladat: 5 nap került a good_days.txt fájlba.
```

A `«…»` közötti részt a felhasználó gépelte be. A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A `good_days.txt` tartalma:

```plaintext
6;21250
7;24450
10;20000
11;28300
12;25750
```

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 4. feladatnál `1` a válasz | mécses: 10, oszlopgyertya: 4, illatgyertya: 3 |
| a 4. feladatnál `13`, majd `12` a válasz | a program egyszer újra kérdez, aztán: mécses: 10, oszlopgyertya: 5, illatgyertya: 1 |
| megkeresed a 10. napot a `good_days.txt` fájlban | benne van: a bevétele pontosan 20 000 Ft |

## Forrás

Az ötlet a 2021. májusi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_kozep/k_infoism_21maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
