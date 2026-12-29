# Kő, papír, olló a gép ellen

**Kezdő feladat: játék a számítógép ellen véletlen számmal, ismétlődő bekéréssel és saját metódusokkal.** Ajánlott idő: 60 perc.

A kő, papír, olló szabálya egyszerű: a kő kicsorbítja az ollót, az olló elvágja a papírt, a papír becsomagolja a követ. Ha ketten ugyanazt mutatják, a kör döntetlen. Írj programot, amellyel a számítógép ellen játszhatsz: az nyeri a mérkőzést, aki előbb ér el **három győzelmet**!

A program számokkal dolgozik: **1 = kő, 2 = papír, 3 = olló**.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `RockPaperScissorsCLI`.
- A szükséges győzelmek száma **konstans** legyen a program elején, és csak ott kelljen átírni, ha valaki öt győzelemig szeretne játszani.
- A lent megnevezett három metódust pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg.
- A program ne álljon le hibával attól, hogy a játékos betűt vagy rossz számot ír be.

## Feladatok

| # | feladat |
|---|---|
| 1. | `int ReadHand()`: bekéri, mit mutat a játékos, és addig kérdez újra, amíg 1-et, 2-t vagy 3-at nem kap. A jó számot adja vissza. |
| 2. | `string HandName(int hand)`: a szám nevét adja vissza (`kő`, `papír` vagy `olló`). |
| 3. | `int Winner(int player, int computer)`: megmondja, ki nyerte a kört. Döntetlennél **0**, ha a játékos nyert, **1**, ha a gép nyert, **2** legyen az eredménye. Ez a metódus ne írjon ki semmit. |
| 4. | Játssz le egy kört! Kérd be a játékos választását, a gépé legyen véletlen szám. Írd ki névvel, ki mit mutatott, és ki nyerte a kört! |
| 5. | Ismételd a köröket addig, amíg valaki el nem éri a három győzelmet! Minden kör előtt írd ki a sorszámát, utána az állást! |
| 6. | A mérkőzés végén írd ki, ki nyert, hány kör volt, és ebből hány lett döntetlen! |
| 7. | Írd ki azt is, hányszor mutattál követ, papírt és ollót! |
| \* | Szorgalmi: a mérkőzés végén kérdezd meg, jöhet-e a visszavágó, és ha igen, kezdődjön minden elölről! |

## Segítség

- Véletlen egész szám 1 és 3 között: `Random.Shared.Next(1, 4)`. A felső határ már nem lehet az eredmény.
- Szövegből szám úgy, hogy hibás adatnál se álljon le a program: az `int.TryParse(szöveg, out int szam)` igazat ad, ha sikerült az átalakítás.
- A `Winner` metódushoz nem kell kilenc esetet felsorolnod. Előbb nézd meg, egyforma-e a két szám, aztán azt a három esetet, amikor a játékos nyer. Ami marad, azt a gép nyerte.

## Ellenőrizd!

A gép választása véletlen, ezért a játékból nehéz kideríteni, jó-e a `Winner` metódus. Hívd meg próbaképpen a program elején mind a kilenc párral, például így: `Console.WriteLine(Winner(1, 3));`. Ezt kell kapnod:

| a játékos | a gép: 1 (kő) | a gép: 2 (papír) | a gép: 3 (olló) |
|---|---|---|---|
| **1 (kő)** | 0 | 2 | 1 |
| **2 (papír)** | 1 | 0 | 2 |
| **3 (olló)** | 2 | 1 | 0 |

## Minta a kimenethez

Egy lejátszott mérkőzés, a második körben egy hibás adattal:

```plaintext
KŐ, PAPÍR, OLLÓ: az nyer, aki előbb ér el 3 győzelmet

1. kör
Mit mutatsz? (1 = kő, 2 = papír, 3 = olló) 2
Te: papír, gép: olló. Ezt a kört a gép nyerte.
Az állás: te 0, gép 1

2. kör
Mit mutatsz? (1 = kő, 2 = papír, 3 = olló) 5
Csak 1, 2 vagy 3 lehet! Mit mutatsz? 3
Te: olló, gép: papír. Ezt a kört te nyerted.
Az állás: te 1, gép 1

3. kör
Mit mutatsz? (1 = kő, 2 = papír, 3 = olló) 1
Te: kő, gép: olló. Ezt a kört te nyerted.
Az állás: te 2, gép 1

4. kör
Mit mutatsz? (1 = kő, 2 = papír, 3 = olló) 2
Te: papír, gép: papír. Döntetlen.
Az állás: te 2, gép 1

5. kör
Mit mutatsz? (1 = kő, 2 = papír, 3 = olló) 3
Te: olló, gép: papír. Ezt a kört te nyerted.
Az állás: te 3, gép 1

Megnyerted a mérkőzést!
Körök: 5, ebből döntetlen: 1
Ezeket mutattad: kő 1, papír 2, olló 2
```

A kimenet formája eltérhet, és a gép nálad mást fog mutatni.

## Forrás

Az ötlet a 2014. októberi középszintű informatikai alapismeretek érettségi II. összetevőjének 4. A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2014osz_kozep/k_infoism_14okt_fl.pdf). A szövegét átírtuk, a feladatot egyszerűsítettük és kiegészítettük.
