# Playfair-titkosírás

**Vizsgaszintű feladat: betűpárok titkosítása és visszafejtése egy 5×5-ös kulcstáblával, saját osztályban.** Ajánlott idő: 90 perc.

A Playfair-titkosírást Charles Wheatstone találta ki 1854-ben, de barátjáról, Lord Playfairről nevezték el, mert ő tette ismertté. A különlegessége, hogy nem betűket, hanem **betűpárokat** cserél ki, ezért jóval nehezebb megfejteni, mint egy egyszerű betűcserét. Írj programot, amely titkosít és visszafejt vele!

## A titkosítás szabályai

A kulcstábla 25 betűből áll, a `Q` hiányzik belőle. A két betű helyét keresd meg a táblában:

| ha a két betű… | akkor mindkettő helyére… | példa |
|---|---|---|
| **egy sorban** van | a tőle **jobbra** lévő kerül; a sor végéről az elejére lépsz | `EX` → `XM`, `MR` → `IE` |
| **egy oszlopban** van | az **alatta** lévő kerül; az oszlop aljáról a tetejére lépsz | `ED` → `DO`, `EV` → `DA` |
| egyik sem | a **saját sorában** maradó, de **a másik betű oszlopában** lévő kerül | `IH` → `MB`, `TH` → `ZB` |

A példák az alábbi kulcstáblával készültek:

```plaintext
P L A Y F
I R E X M
B C D G H
K N O J S
T U V W Z
```

A **visszafejtés** ugyanez visszafelé: egy sorban balra, egy oszlopban felfelé kell lépni. A harmadik szabály visszafelé is ugyanaz.

## A forrásfájlok

| fájl | tartalma |
|---|---|
| [`key-table.txt`](key-table.txt) | a kulcstábla: öt sor, soronként öt betű, szóköz nélkül |
| [`message.txt`](message.txt) | egy angol üzenet egyetlen sorban, már betűpárokra bontva, a párok között szóközzel |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `PlayfairCLI`.
- Saját osztály `PlayfairCipher` néven, külön fájlban (`PlayfairCipher.cs`). A **konstruktora a kulcstábla útvonalát kapja**, és egy `char[,]` mátrixba tölti. A mátrix legyen `private`.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `PlayfairCipher` osztályt a konstruktorával! |
| 1. | Írd ki a kulcstáblát! |
| 2. | Írj metódust `RowOf` és `ColumnOf` néven, amely egy betű sorát, illetve oszlopát adja meg! A számozás 0-tól indul, és ha a betű nincs a táblában, az eredmény `-1`. Kérj be egy angol nagybetűt, és írd ki a sorát és az oszlopát! |
| 3. | Írj metódust `EncodePair` néven, amely egy betűpárt kap, és a titkosított párt adja vissza! Kérj be egy betűpárt, és írd ki a titkosított alakját! A program elkészülte után próbáld ki a szabályok táblázatának mind a hat példájával. |
| 4. | Olvasd be a `message.txt` üzenetét, és írd ki titkosítva, ugyanúgy párokra bontva! |
| 5. | Írj metódust `DecodePair` néven a visszafejtéshez! A titkosított üzenetből állítsd vissza az eredetit, és írd ki! |
| \* | Szorgalmi: kérj be egy tetszőleges angol szöveget, és bontsd te párokra! Előbb dobd el belőle, ami nem betű, és a `Q`-t is. Ha egy párba két egyforma betű kerülne, az első mellé `X`-et tegyél, és a második már a következő párt kezdje. Ha a végén egyedül marad egy betű, az is `X`-et kap. |

## Segítség

- **Az utolsó utáni oszlop az első:** ezt a maradék adja meg: `(column + 1) % 5`. Visszafelé ne vonj ki egyet, mert negatív index lehet belőle: `(column + 4) % 5` ugyanoda lép.
- Mivel a két irány csak a lépésben különbözik, az `EncodePair` és a `DecodePair` hívhat egy közös `private` metódust, amely a lépés nagyságát is megkapja.
- A harmadik szabálynál rajzold le a két betűt a táblába: egy téglalap két szemközti csúcsa. Az eredmény a másik két csúcs.
- Az üzenet párokra bontása: `Split(' ')`, összefűzése: `string.Join(' ', párok)`.

## Minta a kimenethez

```plaintext
1. feladat: A kulcstábla:
	P L A Y F 
	I R E X M 
	B C D G H 
	K N O J S 
	T U V W Z 
2. feladat: Kérek egy angol nagybetűt: S
	Sor: 3, oszlop: 4
3. feladat: Kérek egy betűpárt: DA
	Kódolva: OE
4. feladat: Az üzenet kódolása:
	Eredeti: HI DE TH EG OL DI NT HE TR EX ES TU MP
	Kódolt:  BM OD ZB XD NA BE KU DM UI XM MO UV IF
5. feladat: Visszafejtve: HI DE TH EG OL DI NT HE TR EX ES TU MP
Szorgalmi: Kérek egy angol szöveget: Tennis balls
	Betűpárok: TE NX NI SB AL LS
	Kódolva:   VI JR KR KH YA FN
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az üzenet az `X`-ek nélkül összeolvasva egy angol mondat: „Hide the gold in the tree stump”, vagyis „Rejtsd az aranyat a fatönkbe”.

## Forrás

A 2020. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_emelt/e_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A kulcstábla és az üzenet az eredeti forráscsomagból való.
