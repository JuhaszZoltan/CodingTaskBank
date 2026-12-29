# Tóparti triatlon

**Alapvizsga-szintű feladat időadatokkal: átváltás másodpercre és vissza saját függvényekkel, minimumkeresés több szempont szerint.** Ajánlott idő: 70 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A tóparti triatlonon a versenyzők úsztak, kerékpároztak, végül futottak. A szervezők mindenkinek a három részidejét jegyezték fel, a teljes időt azonban senki nem számolta ki. Írj programot, amely összeadja a részidőket, és megkeresi a győzteseket!

## A forrásfájl

A [`triathlon.csv`](triathlon.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, utána minden sor egy versenyző. Az első pár sor:

```csv
rajtszam;nev;nem;uszas;kerekpar;futas
101;Ambrus Vera;nő;14:20;41:35;26:10
102;Bodnár Gellért;férfi;12:48;38:12;24:12
```

| oszlop | jelentése | típus |
|---|---|---|
| `rajtszam` | a versenyző rajtszáma | egész szám |
| `nev` | a versenyző neve | szöveg |
| `nem` | `nő` vagy `férfi` | szöveg |
| `uszas`, `kerekpar`, `futas` | a részidő `perc:másodperc` alakban | szöveg, ezt váltsd át másodpercre |

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `lake_triathlon.py`. Mentsd a `triathlon.csv` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- Saját osztály `Racer` néven, angol nevű attribútumokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt `with open(...)` blokkban, `encoding="utf-8"` megadásával olvasd be egy objektumlistába. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- Írj két függvényt: a `to_seconds(text: str) -> int` a `perc:másodperc` alakú szöveget váltsa másodpercre, a `to_text(seconds: int) -> str` a másodpercet alakítsa `óra:perc:másodperc` alakú szöveggé, a perc és a másodperc mindig két számjegy legyen. Az objektum a részidőket **másodpercben** tárolja.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `LakeTriathlonCLI`.
- A `triathlon.csv` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. A program által írt fájl is ide kerüljön.
- Saját osztály `Racer` néven, külön fájlban (`Racer.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt egy objektumlistába (`List<Racer>`) olvasd be. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- Írj két `static` metódust a `Racer` osztályba: az `int ToSeconds(string text)` a `perc:másodperc` alakú szöveget váltsa másodpercre, a `string ToText(int seconds)` a másodpercet alakítsa `óra:perc:másodperc` alakú szöveggé, a perc és a másodperc mindig két számjegy legyen. Az objektum a részidőket **másodpercben** tárolja.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hány versenyző ért célba, és közülük hány nő? |
| 2. | Írj az osztályba `total() -> int` (C#-ban: `int Total()`) metódust, amely a versenyző összidejét adja vissza másodpercben! Írd ki a fájlban elsőként szereplő versenyző nevét és összidejét! |
| 3. | Ki nyert a nők, és ki a férfiak között? Írd ki a nevüket és az összidejüket! |
| 4. | Mennyivel ért be később a női győztes, mint a férfi? |
| 5. | Ki volt a leggyorsabb az úszásban, a kerékpározásban és a futásban? Írd ki a részidejüket is! |
| 6. | Hány versenyző teljesítette a távot **legfeljebb** másfél óra alatt? |
| 7. | Írd a `results.txt` fájlba minden versenyző eredményét a beolvasás sorrendjében! Egy sor: `rajtszám;név;összidő`. |

## Minta a kimenethez

```plaintext
1. feladat: 12 versenyző ért célba, közülük 6 nő.
2. feladat: Ambrus Vera összideje: 1:22:05
3. feladat: A győztesek:
    nők: Ambrus Vera, 1:22:05
    férfiak: Bodnár Gellért, 1:15:12
4. feladat: A női győztes ennyivel ért be később: 0:06:53
5. feladat: A leggyorsabbak:
    úszás: Hajdu Marcell, 0:12:39
    kerékpár: Dudás Barnabás, 0:37:58
    futás: Egri Blanka, 0:23:50
6. feladat: Másfél órán belül: 9 versenyző
7. feladat: Az eredmények a results.txt fájlba kerültek.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A `results.txt` első három sora:

```plaintext
101;Ambrus Vera;1:22:05
102;Bodnár Gellért;1:15:12
103;Czakó Lenke;1:24:40
```

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| meghívod: `to_seconds("14:20")` (C#-ban: `Racer.ToSeconds("14:20")`) | 860 |
| meghívod: `to_text(3605)` (C#-ban: `Racer.ToText(3605)`) | `1:00:05`, nem `1:0:5` |
| meghívod: `to_text(860)` (C#-ban: `Racer.ToText(860)`) | `0:14:20` |
| megkeresed a 107-es rajtszámot a `results.txt` fájlban | 1:30:00: ő a 6. feladatban még beleszámít |

## Forrás

Az ötlet a 2015. májusi középszintű informatikai alapismeretek érettségi 4.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2015tavasz_kozep/k_infoism_15maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
