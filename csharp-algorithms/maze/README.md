# Útkeresés labirintusban

**Haladó feladat: egy labirintus beolvasása mátrixba, és út keresése a bejárattól a kijáratig visszalépéssel.** Ajánlott idő: 100 perc.

Hogyan talál ki egy program a labirintusból? Úgy, ahogy te is tennéd: megy előre, amíg tud, és ha zsákutcába jut, visszalép, és másfelé próbálkozik. Csak közben megjelöli, hol járt már, hogy ne tévedjen oda újra. Ezt a módszert **visszalépéses keresésnek** hívják, és most te írod meg.

## A forrásfájlok

Két labirintust kapsz: [`maze-1.txt`](maze-1.txt) és [`maze-2.txt`](maze-2.txt). Minden sor a labirintus egy sora: `X` a fal, a **szóköz** a járható mező. Az első labirintus:

```plaintext
XXXXXXXXXXXX
           X
X      X   X
X      X   X
X  XX  X   X
X        XXX
X  X       X
X  X    X XX
X  X  XXXX X
X          X
X  XX       
XXXXXXXXXXXX
```

- A labirintus legfeljebb 100×100-as, és minden sora ugyanolyan hosszú. **A sor végi szóköz is mező**, ezért ne használj `Trim()`-et, és a szerkesztőd se vágja le!
- A sorokat és az oszlopokat 0-tól számozzuk. A **bejárat** mindig a második sor elején van (`1;0`), a **kijárat** mindig az utolsó előtti sor végén.
- A külső falon máshol nincs nyílás.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `MazeCLI`.
- Saját osztály `Maze` néven, külön fájlban (`Maze.cs`). A **konstruktora a fájl útvonalát kapja**, és egy `private` `char[,]` mátrixba tölti a mezőket. A méretek és a kijárat helye kívülről csak olvasható tulajdonság legyen.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## A keresés menete

A program egyszerre egy mezőn áll. Csak **jobbra** és **lefelé** lép előre; ha egyik sem megy, visszalép oda, ahonnan jött. Az út mezőit `O`, a zsákutcákat `-` jelöli.

```plaintext
kezdd a bejáratnál
ismételd:
    jelöld meg a mezőt O betűvel
    ha a jobb oldali mező szóköz:        lépj jobbra
    különben, ha az alatta lévő szóköz:  lépj lefelé
    különben zsákutca:
        írd át a mezőt - jelre
        ha a bal oldali mező O:  lépj vissza balra
        különben:                lépj vissza felfelé
    ha a kijáratnál vagy:   jelöld meg O betűvel, és kész, van út
    ha a bejáratnál vagy:   kész, így nincs út
```

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Maze` osztályt a konstruktorával! |
| 1. | Kérdezd meg, melyik labirintust nyissa meg a program! |
| 2. | Hány sora és oszlopa van a labirintusnak, és hol van a kijárata? |
| 3. | Rajzold ki a labirintust! |
| 4. | Írd meg a keresést, és hívd meg! Az eredménye egy `bool`: talált-e utat. Írd ki egész mondatban! |
| 5. | Ha van út, rajzold ki a megjelölt labirintust, és írd ki, hány mezőből áll az út, és hány mező bizonyult zsákutcának! |
| \* | Szorgalmi: ez a módszer csak jobbra és lefelé halad, ezért a második labirintusban nem talál utat, pedig van. Írj olyan keresést, amely **mind a négy irányban** lép, és a **legrövidebb** út hosszát adja meg! |

## Segítség

- A sorok számát a `lines.Length`, az oszlopokét az első sor hossza adja. Mátrixból: `cells.GetLength(0)` és `cells.GetLength(1)`.
- Visszalépéskor a bal oldali mező vizsgálata előtt nézd meg, hogy **nem a 0. oszlopban** vagy-e, különben `IndexOutOfRangeException` lehet a vége.
- Ha a program nem áll le, valószínűleg nem írod át a zsákutcát `-` jelre, ezért újra és újra belép.
- Látványosabb, ha minden lépés után újrarajzolod a labirintust: `Console.Clear()`, rajzolás, `Thread.Sleep(100)`.
- **Szorgalmi:** a **szélességi keresés** a jó eszköz. Tedd a bejáratot egy sorba (`Queue`), és jegyezd fel, hogy 1 mező. Vedd ki mindig a sor elejét, és minden még be nem járt, járható szomszédjához írj eggyel nagyobb számot, majd tedd a sor végére. A kijáratnál álló szám a legrövidebb út hossza.

## Minta a kimenethez

Az első labirintussal:

```plaintext
1. feladat: Melyik labirintust nyissam meg (1 vagy 2)? 1
2. feladat: Sorok: 12, oszlopok: 12, a kijárat helye: 10;11
3. feladat: A labirintus:
	XXXXXXXXXXXX
	           X
	X      X   X
	X      X   X
	X  XX  X   X
	X        XXX
	X  X       X
	X  X    X XX
	X  X  XXXX X
	X          X
	X  XX       
	XXXXXXXXXXXX
4. feladat: Útkeresés:
	Van út a kijáratig.
5. feladat: Az út 21 mező, zsákutcának bizonyult 28 mező:
	XXXXXXXXXXXX
	OOOOOO-----X
	X    O-X---X
	X    O-X---X
	X  XXO-X---X
	X    O---XXX
	X  X O-----X
	X  X O--X-XX
	X  X OXXXX X
	X    OOOOOOX
	X  XX     OO
	XXXXXXXXXXXX
Szorgalmi: A legrövidebb út mind a négy irányban lépve: 21 mező
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A második labirintushoz ezeket kell kapnod:

| mit | eredmény |
|---|---|
| mérete és kijárata | 12 sor, 12 oszlop, `10;11` |
| a 4. feladat | ezzel a módszerrel nincs út |
| a szorgalmi feladat | 23 mező |

## Forrás

A 2023. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_emelt/e_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A két labirintus az eredeti forráscsomagból való.
