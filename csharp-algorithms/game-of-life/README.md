# Életjáték

**Haladó feladat: Conway életjátéka mátrixban, generációról generációra, élő konzolos megjelenítéssel.** Ajánlott idő: 90 perc.

Az életjátékot John Horton Conway angol matematikus találta ki. Játékosa valójában nincs: megadsz egy kezdőállást, és onnantól a sejtek négy egyszerű szabály szerint élnek, szaporodnak és pusztulnak. Írj szimulátort hozzá, és figyeld meg, mi lesz egy tízszer tízes világ sorsa!

## A szabályok

Egy mező szomszédja a körülötte lévő legfeljebb **nyolc** mező, az átlósak is. Minden új generációban:

| a mező most | élő szomszédai | a következő generációban |
|---|---|---|
| élő sejt | kettőnél kevesebb | elpusztul (magányos) |
| élő sejt | kettő vagy három | életben marad |
| élő sejt | háromnál több | elpusztul (nincs hely) |
| üres | pontosan három | új sejt születik |

A változás **egyszerre** történik az egész táblán: minden szomszédot az előző generációban kell megszámolni.

## A forrásfájl

A [`start.txt`](start.txt) a kezdőállás, soronként egy sor a táblából: `1` az élő sejt, `0` az üres mező. Minden sora ugyanolyan hosszú. A te programod más méretű táblával is működjön.

```plaintext
0100000000
0010000000
1110000000
0000000110
0000000110
0000000000
0001110000
0000000000
0000000010
0000000010
```

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `GameOfLifeCLI`.
- Saját osztály `LifeSimulation` néven, külön fájlban (`LifeSimulation.cs`). A mátrix `private`, a sorok és az oszlopok száma, a generáció sorszáma és az élő sejtek száma kívülről csak olvasható tulajdonság legyen.
- A `Step()` metódus egy generációval lépteti a táblát, és **azt adja vissza, változott-e valami**.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `LifeSimulation` osztályt! Az egyik konstruktora a fájl útvonalát kapja. |
| 1. | Mekkora a tábla, és hány élő sejttel indul? |
| 2. | Rajzold ki a táblát! A szélét `X` keret jelölje, az élő sejtet `S`, az üres mezőt szóköz. |
| 3. | Írd meg a `Step()` metódust! Lépj egyet, és rajzold ki az 1. generációt! |
| 4. | Lépj tovább, amíg a tábla változik, és minden generációról írd ki, hány élő sejt van! |
| 5. | Hányadik generáció óta nem változik a tábla? Rajzold ki a végállapotot! |
| 6. | Írj egy második konstruktort, amely két számot kap, a sorok és az oszlopok számát, és **véletlenszerűen** tölti fel a táblát! Indíts egy 20×40-es világot, és rajzold ki fél másodpercenként a következő generációt, amíg a felhasználó meg nem nyom egy billentyűt! |
| \* | Szorgalmi: alakítsd át a világot úgy, hogy a **szélei összeérjenek**: a jobb szélső oszlop szomszédja a bal szélső, a legalsó sor szomszédja a legfelső. Hányadik generációban pusztul el a `start.txt` utolsó sejtje? |

## Segítség

- **A szélek:** ha a mátrix minden oldalon eggyel nagyobb, mint a tábla, és ez a külső keret mindig üres, akkor a szélső mezőknél sem kell külön feltétel. A tábla mezői ilyenkor 1-től számozódnak.
- **Két mátrix kell:** az új állapotot egy másik mátrixba írd, és csak a legvégén cseréld le vele a régit. Ha ugyanabba írsz, a később vizsgált mezők már rossz szomszédokat látnak.
- A szomszédok számához két egymásba ágyazott ciklus kell a mező körüli 3×3-as részre. A mező saját magát ne számolja bele!
- **Animáció:** `Console.Clear()`, rajzolás, `Thread.Sleep(500)`. A ciklus feltétele: `!Console.KeyAvailable`.
- Ha az 1. generáció jó, a többi is az lesz: vesd össze a mintával mezőről mezőre.

## Minta a kimenethez

```plaintext
1. feladat: Méret: 10×10, élő sejtek: 14
2. feladat: A kezdőállás:
	XXXXXXXXXXXX
	X S        X
	X  S       X
	XSSS       X
	X       SS X
	X       SS X
	X          X
	X   SSS    X
	X          X
	X        S X
	X        S X
	XXXXXXXXXXXX
3. feladat: Az 1. generáció (12 élő sejt):
	XXXXXXXXXXXX
	X          X
	XS S       X
	X SS       X
	X S     SS X
	X       SS X
	X    S     X
	X    S     X
	X    S     X
	X          X
	X          X
	XXXXXXXXXXXX
4. feladat: Az élő sejtek száma a további generációkban:
	  2. generáció:  12
	  3. generáció:  12
	  4. generáció:  12
	  5. generáció:  12
	  6. generáció:  12
	  7. generáció:  13
	  8. generáció:  10
	  9. generáció:   8
	 10. generáció:   7
	 11. generáció:   8
5. feladat: A 11. generáció óta nem változik:
	XXXXXXXXXXXX
	X          X
	X          X
	X          X
	X       SS X
	X       SS X
	X          X
	X   SS     X
	X   SS     X
	X          X
	X          X
	XXXXXXXXXXXX
Szorgalmi: Összeérő szélekkel a 38. generációban pusztul el az utolsó sejt.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A 6. feladat kimenete minden futáskor más, ezért nincs a mintában.

Nézd meg, mi történt: a bal felső sarokból egy **sikló** indul el átlósan lefelé, a három egymás melletti sejt **villog**, a négyzet pedig addig marad mozdulatlan, amíg semmi nem zavarja meg.

## Forrás

A 2021. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_emelt/e_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A kezdőállást mi terveztük.
