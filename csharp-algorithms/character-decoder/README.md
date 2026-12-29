# Karakterek képpontokból

**Vizsgaszintű feladat: képpontokból rajzolt betűk beolvasása, megjelenítése és felismerése összehasonlítással.** Ajánlott idő: 90 perc.

A szövegfelismerő programok egy képet kapnak, és betűket adnak vissza. Ebben a feladatban a legegyszerűbb változatot írod meg: minden betű 4 képpont széles és 7 képpont magas, egy képpont vagy fekete, vagy fehér. Van egy készleted, amelyben minden betűről tudod, hogyan néz ki, és egy üzeneted, amelynek csak a képét ismered. Fejtsd meg!

## A forrásfájlok

Mindkét fájl `UTF-8` kódolású, és ugyanolyan szerkezetű: **nyolc sor egy betű**. Az első sorban maga a betű áll, a következő hétben a képe: `1` a fekete, `0` a fehér képpont.

| fájl | tartalma |
|---|---|
| [`font.txt`](font.txt) | a betűkészlet: az ismert betűk és a képük |
| [`message.txt`](message.txt) | az üzenet betűinek képe, az olvasás sorrendjében; a betű helyén mindenhol `?` áll |

Így néz ki a készletben az `R`, és így jelenik meg a képernyőn:

```plaintext
R
1110      ███
1001      █  █
1001      █  █
1110      ███
1100      ██
1010      █ █
1001      █  █
```

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `CharacterDecoderCLI`.
- Saját osztály `Glyph` néven, külön fájlban (`Glyph.cs`). Egy példánya **egy betű és a képe**. A megjelenítés és az összehasonlítás az osztály metódusa legyen.
- A két fájl beolvasását **ugyanaz a metódus** végezze: az útvonalat kapja, és egy `List<Glyph>` listát ad vissza.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Glyph` osztályt és a beolvasó metódust! |
| 1. | Hány betű van a készletben, és melyek azok? |
| 2. | Kérj be egy betűt! Csak **egyetlen angol nagybetűt** fogadj el: minden más válasz után kérdezd meg újra! |
| 3. | Jelenítsd meg a bekért betű képét! Ha nincs a készletben, ezt írd ki. |
| 4. | Hány betűből áll az üzenet? |
| 5. | Írj metódust `Matches` néven a `Glyph` osztályba! Egy másik `Glyph` példányt kap, és akkor ad vissza igazat, ha a két kép **minden képpontja** egyezik. Ezzel fejtsd meg az üzenetet! Ha egy betű képe nem szerepel a készletben, a helyére `?` kerüljön. |
| \* | Szorgalmi: az üzenet egyik képe hibás, ezért maradt benne `?`. Keresd meg a készletből azt a betűt, amelyik a legkevesebb képpontban tér el tőle! Írd ki a hibás képet, a legközelebbi betűt és az eltérő képpontok számát! |

## Segítség

- A nyolc soros blokkokat úgy olvasd, hogy a `File.ReadAllLines()` tömbjén **nyolcasával** lépkedsz: `i` a betű sora, `i + 1` és `i + 7` között van a képe.
- A teli képpont karaktere a `█`, a Unicode-ban U+2588. Innen kimásolhatod. Ha a konzol nem jeleníti meg, írj helyette `#` jelet.
- A 2. feladathoz a `do … while` ciklus illik, mert legalább egyszer mindenképp kérdezni kell.
- Két tömböt vagy listát az `==` **nem a tartalma szerint** hasonlít össze. Menj végig a képpontokon!
- A szorgalmi feladathoz számold meg az eltérő képpontokat. A `Matches` ezután egy sor: nulla eltérés.

## Minta a kimenethez

```plaintext
1. feladat: Betűk a készletben: 12 (ABCDEFGHIRTS)
2. feladat: Kérek egy angol nagybetűt: a
2. feladat: Kérek egy angol nagybetűt: 5
2. feladat: Kérek egy angol nagybetűt: R
3. feladat: A(z) R betű képe:
	███ 
	█  █
	█  █
	███ 
	██  
	█ █ 
	█  █
4. feladat: Betűk az üzenetben: 9
5. feladat: A megfejtés: ERET?SEGI
Szorgalmi: A hibás képek és a hozzájuk legközelebbi betű:
	████
	  █ 
	  █ 
	  █ 
	  █ 
	  █ 
	  █ 
	Legközelebbi betű: T, eltérés: 1 képpont
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A mintában a felhasználó először egy kisbetűt, aztán egy számjegyet írt be, és csak harmadszorra adott meg jó betűt.

## Forrás

A 2022. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_emelt/e_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A betűk képe az eredeti forráscsomagból való.
