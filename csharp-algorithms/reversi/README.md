# Reversi

**Haladó feladat: egy táblás játék állásának elemzése mátrixszal, nyolc irányban, a legjobb lépés megkereséséig.** Ajánlott idő: 100 perc.

A reversit ketten játsszák 8×8-as táblán, kék és fehér korongokkal. Kapsz egy megkezdett állást: a programod megszámolja a korongokat, megkeresi a szabályos lépéseket, és megmondja, melyikkel járna jobban a játékos.

## A szabály, amennyi a feladathoz kell

- A játékos egy **üres mezőre** teszi le a korongját.
- A lépés akkor **szabályos**, ha legalább egy irányban közrefogja az ellenfél korongjait: a letett korong és a játékos egy másik korongja között egyenes vonalban **csak az ellenfél korongjai** vannak, és legalább egy ilyen van.
- Az irány lehet vízszintes, függőleges és átlós is, vagyis összesen nyolc.
- A közrefogott korongok **megfordulnak**, a játékos színére váltanak, mégpedig minden irányban, amelyben közre vannak fogva.

Az irányt két szám adja meg: mennyit változik a sor, és mennyit az oszlop.

|   | balra | helyben | jobbra |
|---|---|---|---|
| **felfelé** | `-1;-1` | `-1;0` | `-1;1` |
| **helyben** | `0;-1` | a letett korong | `0;1` |
| **lefelé** | `1;-1` | `1;0` | `1;1` |

## A forrásfájl

A [`board.txt`](board.txt) nyolc sor, soronként nyolc karakter: `K` a kék korong, `F` a fehér, `#` az üres mező. A sorokat és az oszlopokat is **0-tól 7-ig** számozzuk.

```plaintext
  01234567
0 ########
1 ########
2 #FFFFF##
3 ##FFF###
4 K#KFKKK#
5 KKKKF#F#
6 K####F##
7 ########
```

Példa: ha kék az `1;5` mezőre lép, átlósan balra lefelé (`1;-1`) két fehér korong következik (`2;4`, `3;3`), utánuk egy kék (`4;2`). Ez a kettő megfordul. A `3;5` mezőre viszont fehér nem léphet, mert egyik irányban sem fog közre csak kék korongokat.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `ReversiCLI`.
- Saját osztály `Board` néven, külön fájlban (`Board.cs`). A **konstruktora a fájl útvonalát kapja**, és egy `private` `char[,]` mátrixba tölti az állást. A számolás és a lépés is ennek az osztálynak a metódusa legyen.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Board` osztályt a konstruktorával! |
| 1. | Írd ki az állást, a sorok és az oszlopok számával együtt! |
| 2. | Hány kék, hány fehér korong és hány üres mező van a táblán? A számolást egyetlen metódus végezze, amely paraméterben kapja, mit számoljon. |
| 3. | Írj metódust `CountFlips` néven! Megkapja a játékos betűjelét, egy üres mező sorát és oszlopát, meg egy irányt, és azt adja vissza, hány korong fordulna meg **abban az irányban**. Ha a lépés ott nem fog közre semmit, az eredmény 0. Az öt adatot egyetlen sorban kérd be, pontosvesszővel elválasztva, például `F;4;1;0;1`. |
| 4. | Írd ki mindkét játékos összes szabályos lépését! Minden lépés után zárójelben álljon, összesen hány korongot fordítana meg. |
| 5. | Melyik lépéssel fordítaná meg kék a legtöbb korongot? |
| \* | Szorgalmi: tedd meg kék legjobb lépését, vagyis tedd le a korongot, fordítsd meg a közrefogottakat, majd írd ki az új állást és az összesítést! |

## Segítség

A `CountFlips` menete:

```plaintext
lépj egyet a megadott irányba
amíg a táblán belül vagy, és ott az ellenfél korongja áll:
    számold meg, és lépj tovább ugyanabba az irányba
ha még a táblán vagy, és ott a játékos saját korongja áll:
    a számláló az eredmény
különben:
    az eredmény 0
```

- A „táblán belül” feltételt **előbb** vizsgáld, mint a mezőt, különben `IndexOutOfRangeException` lesz belőle. Érdemes külön metódusba tenni.
- A nyolc irányt két egymásba ágyazott ciklus adja: mindkettő `-1`-től `1`-ig megy, a `0;0` párt hagyd ki.
- A szabályos lépés egyszerűen az, amelyik **összesen** legalább egy korongot megfordít, és üres mezőre lép.
- A szorgalmi feladatnál előbb számold ki, melyik irányban hány korong fordul, és csak utána írd át őket.

## Minta a kimenethez

```plaintext
1. feladat: Az állás:
	  01234567
	0 ########
	1 ########
	2 #FFFFF##
	3 ##FFF###
	4 K#KFKKK#
	5 KKKKF#F#
	6 K####F##
	7 ########
2. feladat: K: 10, F: 12, üres: 42
3. feladat: játékos;sor;oszlop;sorirány;oszlopirány: F;4;1;0;1
	Megfordított korongok ebben az irányban: 1
4. feladat: Szabályos lépések:
	K: 1;1 (2), 1;2 (4), 1;3 (3), 1;4 (2), 1;5 (2), 1;6 (3), 5;5 (1), 6;3 (1), 6;4 (1), 6;6 (1), 6;7 (1)
	F: 3;6 (2), 4;1 (1), 4;7 (3), 5;5 (1), 6;1 (1), 6;2 (2), 6;3 (1)
5. feladat: K legjobb lépése: 1;2, 4 korongot fordít meg.
Szorgalmi: Az állás a lépés után:
	  01234567
	0 ########
	1 ##K#####
	2 #FKKFF##
	3 ##KFK###
	4 K#KFKKK#
	5 KKKKF#F#
	6 K####F##
	7 ########
	K: 15, F: 8, üres: 41
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Más irányokkal is próbáld ki a 3. feladatot: a `K;1;5;1;-1` eredménye 2, az `F;3;5;1;0` eredménye 0.

## Forrás

A 2017. októberi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_emelt/e_infoism_17okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. Az állás az eredeti forráscsomagból való.
