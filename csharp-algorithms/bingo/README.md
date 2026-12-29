# Bingó

**Vizsgaszintű feladat: 5×5-ös kártyák mátrixban, sorok, oszlopok és átlók ellenőrzése, és egy teljes játék lejátszása.** Ajánlott idő: 100 perc.

A bingóban minden játékos egy 5×5-ös kártyát kap 24 számmal, a kártya közepén pedig egy szabad mező van. A játékvezető 1 és 75 közötti számokat húz, mindegyiket legfeljebb egyszer, a játékosok pedig bejelölik, amelyik a kártyájukon is szerepel. Az nyer, akinek először gyűlik össze öt bejelölt mezője egymás mellett. Írj programot, amely lejátszik egy játékot tizenegy játékossal!

## A szabály pontosan

- A középső mező (`X`) **mindig bejelöltnek számít**.
- Bingó van, ha egy teljes **sor**, egy teljes **oszlop** vagy a két **átló** valamelyike be van jelölve.
- Ugyanannál a húzásnál **többen is nyerhetnek**.

## A forrásfájlok

A [`cards.txt`](cards.txt) `UTF-8` kódolású. **Hat sor egy kártya**: az első a játékos neve, utána az öt sor számai pontosvesszővel (`;`) elválasztva. Az eleje:

```plaintext
Andi
6;22;37;56;66
8;27;31;50;63
2;19;X;47;73
12;29;33;52;62
11;16;42;51;75
```

A [`draws.txt`](draws.txt) egy játék húzásait tartalmazza sorrendben, soronként egy számot. Mind a 75 szám szerepel benne, de a játék hamarabb véget ér.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `BingoCLI`.
- Saját osztály `BingoCard` néven, külön fájlban (`BingoCard.cs`): ismeri a játékos nevét, a kártya számait és azt, melyik mező van bejelölve. A **`Mark(int number)`** metódus jelöl be egy számot, a **`HasBingo`** tulajdonság mondja meg, van-e bingó.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `BingoCard` osztályt, és olvasd be a kártyákat egy `List<BingoCard>` listába! |
| 1. | Hány játékos vesz részt? |
| 2. | Próbáld ki a jelölést: az első játékos, Andi kártyáján jelöld be a 22-t, a 31-et és a 74-et, majd jelenítsd meg a kártyát! A bejelölt szám látszódjon, a többi helyén pont álljon. A 74 nincs Andi kártyáján, ettől a program nem állhat le. |
| 3. | Próbáld ki a bingót is: jelöld be Andi első oszlopának számait (6, 8, 2, 12, 11), és **mindegyik után** írd ki, van-e már bingója! |
| 4. | Töröld a próbajelöléseket, és játszd le a `draws.txt` játékát! Addig húzz, amíg valakinek bingója nem lesz. Írd ki sorszámozva a kihúzott számokat, soronként tízet! |
| 5. | Ki nyert? Írd ki minden nyertes nevét és kártyáját! |
| 6. | Játssz le egy másik játékot, amelyben a **számok sorrendje véletlen**, ismétlődés nélkül! Írd ki, hány szám kellett hozzá, és ki nyert! Ennek az eredménye minden futáskor más. |
| \* | Szorgalmi: átlagosan hány szám kell a bingóhoz ennek a tizenegy játékosnak? Játssz le 10 000 véletlen játékot, és írd ki az átlagot! 25 körüli számot kell kapnod. |

## Segítség

- Két külön mátrix kell: egy `int[,]` a számoknak és egy `bool[,]` a jelöléseknek. Ha egyben tárolod, egy bejelölt számot később nem tudsz visszaalakítani.
- **Sorok, oszlopok, átlók** egy 5×5-ös mátrixban, ahol `i` és `j` 0 és 4 közötti:

| mit nézel | a mezők indexe |
|---|---|
| az `i`. sor | `[i, j]`, ahol `j` végigmegy |
| az `i`. oszlop | `[j, i]`, ahol `j` végigmegy |
| az egyik átló | `[i, i]` |
| a másik átló | `[i, 4 - i]` |

- A 4. és a 6. feladat ugyanaz a játék más számsorral. Írj hozzá egy metódust, amely a kártyákat és a húzások tömbjét kapja, és azt adja vissza, hány húzás kellett.
- Véletlen sorrend ismétlődés nélkül: tedd a számokat 1-től 75-ig egy tömbbe, majd keverd meg: `Random.Shared.Shuffle(numbers)`.
- Igazítás jobbra, három karakteren: `{number,3}`.

## Minta a kimenethez

```plaintext
1. feladat: Játékosok száma: 11
2. feladat: Andi kártyája a 22, a 31 és a 74 kihúzása után:
	  . 22  .  .  .
	  .  . 31  .  .
	  .  .  X  .  .
	  .  .  .  .  .
	  .  .  .  .  .
3. feladat: Andi első oszlopának kihúzása közben:
	6 után: még nincs bingó
	8 után: még nincs bingó
	2 után: még nincs bingó
	12 után: még nincs bingó
	11 után: bingó!
4. feladat: Kihúzott számok (28 db):
   1. 62   2.  6   3. 32   4. 60   5. 65   6. 63   7. 28   8. 45   9. 16  10. 68
  11. 50  12. 70  13. 38  14. 24  15. 69  16. 19  17. 43  18. 31  19. 57  20. 58
  21. 47  22. 14  23. 75  24. 54  25.  3  26. 17  27. 25  28. 52
5. feladat: Nyertesek:
	Anna
	  . 16 31 57 62
	  3  .  . 52 70
	  .  .  X 50  .
	  . 24  .  .  .
	 14 25  . 54  .
	Pali
	  . 17 43 47  .
	  .  .  . 60 70
	  .  .  X 50 62
	 14  . 45 52  .
	  . 16  . 58 63
6. feladat: Véletlen sorrenddel 15 szám kellett, nyert: Andi
Szorgalmi: 10000 játék átlaga: 25,2 szám
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A 6. és a szorgalmi feladat eredménye nálad más lesz.

## Forrás

A 2023. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_emelt/e_infoism_23okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A kártyák az eredeti forráscsomagból valók, a húzások sorrendjét mi állítottuk össze.
