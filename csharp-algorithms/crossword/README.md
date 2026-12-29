# Keresztrejtvény rácsa

**Haladó feladat: egy keresztrejtvény beolvasása mátrixba, a szavak hosszának statisztikája és a mezők automatikus számozása.** Ajánlott idő: 100 perc.

A keresztrejtvényben a szavakat fekete mezők választják el egymástól, és minden szó első mezőjében egy szám áll: erre hivatkoznak a meghatározások. A számokat szerkesztéskor nem kézzel osztják ki. Írj programot, amely egy üres rácsból kiszámolja, milyen hosszú szavak kellenek bele, és beszámozza a mezőket!

## A forrásfájlok

Két rejtvényt kapsz: [`grid-1.txt`](grid-1.txt) és [`grid-2.txt`](grid-2.txt). Minden sor a rács egy sora: `#` a fekete, `-` az üres, kitöltendő mező. Az első rejtvény:

```plaintext
----#----
---#----#
--#--#-#-
-#----#--
----#----
--#----#-
-#-#--#--
#----#---
----#----
```

A rácsok mérete különböző, legfeljebb 15×15-ös, és nem biztos, hogy négyzet alakú.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `CrosswordCLI`.
- Saját osztály `CrosswordGrid` néven, külön fájlban (`CrosswordGrid.cs`). A **konstruktora a fájl útvonalát kapja**. A mezők egy `char[,]`, a számok egy `int[,]` mátrixban legyenek, mindkettő `private`.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `CrosswordGrid` osztályt a konstruktorával! |
| 1. | Kérdezd meg, melyik rejtvényt nyissa meg a program! |
| 2. | Hány sora és hány oszlopa van a rácsnak? |
| 3. | Rajzold ki a rejtvényt! Egy üres mező két karakter, `[]`, egy fekete `##`. |
| 4. | Hány betűs a **leghosszabb függőleges** szó? |
| 5. | Készíts statisztikát a **vízszintes** szavakról: melyik hosszúságból hány van? Hossz szerint növekvő sorrendben írd ki! Az egyetlen mező nem szó. |
| 6. | Számozd be a rácsot, és rajzold ki úgy, hogy a számozott mezőkben a két számjegyű szám álljon! |
| \* | Szorgalmi: készítsd elő a meghatározások listáját! Írd ki külön a vízszintes és a függőleges szavak sorszámát, zárójelben a hosszukkal! |

**A számozás szabálya:** soronként haladunk, fentről lefelé, egy soron belül balról jobbra. Egy üres mező akkor kapja meg a következő számot, ha ott **vízszintes vagy függőleges szó kezdődik**. Ha mindkettő, akkor is csak egy számot kap.

## Segítség

- **Keret a rács köré:** ha a mátrix minden oldalon eggyel nagyobb, és a szélét fekete mezőkkel töltöd fel, a rács széle és a fekete mező ugyanúgy viselkedik. Nem kell külön vizsgálnod, hogy kilépsz-e a rácsból.
- **Hol kezdődik vízszintes szó?** Ahol a mező üres, tőle balra fekete van, jobbra viszont üres. A függőleges ugyanez fel és le irányban.
- **5. feladat:** számold a sorban egymás után álló üres mezőket. Fekete mezőhöz érve, ha a számláló legalább 2, egy szó véget ért; utána nullázd. A darabszámokhoz jó a `Dictionary<int, int>`, a `SortedDictionary<int, int>` pedig rögtön sorrendben is tartja őket.
- Két számjegyűre kiegészítve: `{number:00}`.

## Minta a kimenethez

Az első rejtvénnyel:

```plaintext
1. feladat: Melyik rejtvényt nyissam meg (1 vagy 2)? 1
2. feladat: Sorok száma: 9, oszlopok száma: 9
3. feladat: A rejtvény:
	[][][][]##[][][][]
	[][][]##[][][][]##
	[][]##[][]##[]##[]
	[]##[][][][]##[][]
	[][][][]##[][][][]
	[][]##[][][][]##[]
	[]##[]##[][]##[][]
	##[][][][]##[][][]
	[][][][]##[][][][]
4. feladat: A leghosszabb függőleges szó: 7 betű
5. feladat: A vízszintes szavak hossza:
	2 betűs: 6 db
	3 betűs: 2 db
	4 betűs: 10 db
6. feladat: A rejtvény számokkal:
	010203[]##040506[]
	07[][]##08[][][]##
	09[]##10[]##[]##11
	[]##12[][]13##14[]
	1516[][]##1718[][]
	19[]##2021[][]##[]
	[]##22##23[]##24[]
	##25[]26[]##27[][]
	28[][][]##29[][][]
Szorgalmi: A szavak sorszáma és hossza:
	Vízszintes: 1 (4), 4 (4), 7 (3), 8 (4), 9 (2), 10 (2), 12 (4), 14 (2), 15 (4), 17 (4), 19 (2), 20 (4), 23 (2), 24 (2), 25 (4), 27 (3), 28 (4), 29 (4)
	Függőleges: 1 (7), 2 (3), 3 (2), 4 (2), 5 (3), 6 (2), 8 (3), 10 (4), 11 (7), 12 (2), 13 (4), 14 (2), 16 (2), 18 (2), 21 (3), 22 (3), 24 (3), 25 (2), 26 (2), 27 (2)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A második rejtvényhez ezeket kell kapnod:

| mit | eredmény |
|---|---|
| mérete | 8 sor, 11 oszlop |
| a leghosszabb függőleges szó | 8 betű |
| a vízszintes szavak | 3 betűs: 6 db, 4 betűs: 2 db, 5 betűs: 2 db, 7 betűs: 1 db, 10 betűs: 1 db |
| a legnagyobb szám a rácsban | 21, az utolsó sorban |

## Forrás

A 2024. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_emelt/e_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A két rács az eredeti forráscsomagból való.
