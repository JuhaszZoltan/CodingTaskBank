# Árad a Kanyargó

**Alapvizsga-szintű feladat: számsorozat beolvasása szövegfájlból, átlag, maximum, megszámolás, a leghosszabb növekvő szakasz és fájlba írás.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A Kanyargó (kitalált) folyó, és tavasszal kétszer is kilépett a medréből. A vízmércét minden reggel hét órakor leolvasták, március 1-jétől április 30-ig. Írj programot, amely a feljegyzésekből megmutatja, mikor volt a legnagyobb a baj, és meddig áradt a folyó!

## A forrásfájl

A [`water-levels.txt`](water-levels.txt) `UTF-8` kódolású szövegfájl, fejléc nélkül. Minden sorában egyetlen egész szám áll: az aznapi vízállás centiméterben. Az első sor az 1. nap (március 1.), az utolsó a 61. nap (április 30.). Az eleje:

```plaintext
212
208
205
```

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `river_levels.py`.
- Mentsd a `water-levels.txt` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- A vízállásokat egész számokból álló listában tárold. A program akkor is működjön, ha a fájlban több vagy kevesebb nap adata áll.
- Az összegzést, a keresést és a megszámolást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- Minden kiírás a feladat sorszámával kezdődjön.
- A napok sorszáma 1-től indul, a lista indexe 0-tól: figyelj rá minden feladatnál!
- A mintában tizedesvessző van; nálad pont jelenik meg, ez így jó.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `RiverLevelsCLI`.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A vízállásokat egész számokból álló tömbben (`int[]`) vagy listában tárold. A program akkor is működjön, ha a fájlban több vagy kevesebb nap adata áll.
- Minden kiírás a feladat sorszámával kezdődjön.
- A napok sorszáma 1-től indul, a tömb indexe 0-tól: figyelj rá minden feladatnál!

## Feladatok

| # | feladat |
|---|---|
| 1. | Olvasd be a fájl tartalmát, és írd ki, hány nap adatát tartalmazza! |
| 2. | Mennyi volt az átlagos vízállás egy tizedesjegyre kerekítve? |
| 3. | Mennyi volt a legmagasabb vízállás, és hányadik napon mérték először? |
| 4. | Írj `count_at_least(levels: list[int], limit: int) -> int` (C#-ban: `int CountAtLeast(int[] levels, int limit)`) függvényt (C#-ban: metódust): hány napon volt a vízállás legalább `limit` centiméter? Ezzel írd ki, hány napon érte el a víz az I. (450 cm), a II. (550 cm) és a III. (650 cm) készültségi szintet! |
| 5. | A napok hány százalékában volt legalább I. fokú készültség? Egy tizedesjegyre kerekítve írd ki! |
| 6. | Melyik volt a leghosszabb áradás, vagyis a leghosszabb olyan időszak, amelyben a víz **minden nap magasabban állt, mint az előző napon**? Az a nap is beleszámít, amelyikről az emelkedés elindult. Írd ki, hány napig tartott, hányadik naptól hányadik napig, és közben hány centimétert emelkedett a víz! Ha több egyforma hosszú van, az elsőt add meg! |
| 7. | Írj `save_days(path: str, levels: list[int], first_day: int, last_day: int) -> None` (C#-ban: `void SaveDays(string path, int[] levels, int firstDay, int lastDay)`) függvényt (C#-ban: metódust), amely a megadott napok adatait fájlba írja, soronként `nap;vízállás` alakban! Ezzel mentsd el az áprilisi napokat (a 32. naptól a 61. napig) az `april.txt` fájlba, a forrásfájl mellé! |
| \* | Szorgalmi: rajzold ki a konzolra a vízállást, naponként egy sorba annyi `#` jelet írva, ahányszor 20 cm a vízállás! |

## Segítség

### Pythonban

- Beolvasás: `with open("water-levels.txt", encoding="utf-8") as file:`, utána `for line in file:`.
- A 6. feladathoz két dolgot kell megjegyezned: hol kezdődött a mostani emelkedés, és mi volt eddig a leghosszabb. Ha a mai érték nem nagyobb a tegnapinál, ma új időszak kezdődik.
- Írás fájlba: `with open(path, "w", encoding="utf-8") as file:`, utána `file.write(…)`; a sor végére a `\n` is kell.

### C#-ban

- A `File.ReadAllLines(útvonal)` a fájl sorait adja vissza szövegtömbként. Az útvonal, ha a fájl a `data` mappában van: `@"..\..\..\data\water-levels.txt"`.
- A 6. feladathoz két dolgot kell megjegyezned: hol kezdődött a mostani emelkedés, és mi volt eddig a leghosszabb. Ha a mai érték nem nagyobb a tegnapinál, ma új időszak kezdődik.
- Írás fájlba: `using StreamWriter writer = new(path);`, utána a `writer.WriteLine` ugyanúgy működik, mint a `Console.WriteLine`.

## Minta a kimenethez

```plaintext
1. feladat: Beolvasva: 61 nap
2. feladat: Az átlagos vízállás: 420,7 cm
3. feladat: A legmagasabb vízállás: 676 cm, a 40. napon
4. feladat: Készültségi napok:
	legalább 450 cm: 24 nap
	legalább 550 cm: 10 nap
	legalább 650 cm: 4 nap
5. feladat: A napok 39,3%-ában volt készültség.
6. feladat: A leghosszabb áradás 14 napig tartott: a 27. naptól a 40. napig, közben 322 cm-t emelkedett a víz.
7. feladat: Az április adatai az april.txt fájlba kerültek.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az `april.txt` 30 sorból áll, az első sora `32;424`, az utolsó `61;328`.

## Forrás

Az ötlet a 2016. októberi középszintű informatikai alapismeretek érettségi II. összetevőjének 4. A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2016osz_kozep/k_infoism_16okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
