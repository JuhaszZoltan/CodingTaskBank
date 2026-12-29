# Titkosírás forgó ráccsal

**Haladó feladat: egy forgatható kódlemez szimulálása mátrixszal, kivételdobással és a rács szabályosságának ellenőrzésével.** Ajánlott idő: 100 perc.

Verne Gyula *Sándor Mátyás* című regényében egy elfogott postagalamb titkos üzenetét csak az tudja elolvasni, akinek megvan hozzá a kivágott papírlap. Ezt a papírlapot, a **forgó rácsot** a valóságban is használták titkosításra. Írj programot, amely egy 8×8-as ráccsal titkosít, és el is dönti, hogy a rács egyáltalán használható-e!

## Hogyan működik?

Vegyünk egy kisebb, 4×4-es példát. A rácson négy ablak van, itt `A` jelöli őket. A titkosítandó szöveg: `HOLNAP REGGEL HAT.`

1. **Előkészítés.** A szóközöket és az írásjeleket elhagyjuk, a végét `X`-ekkel egészítjük ki, amíg ki nem tölti a táblázatot: `HOLNAPREGGELHATX` (4 × 4 = 16 betű).
2. **Írás az ablakokba.** A rácsot a táblázatra tesszük, és minden ablakba egy betűt írunk. **Oszloponként haladunk balról jobbra, egy oszlopon belül fentről lefelé.**
3. **Forgatás.** Ha minden ablak betelt, a rácsot 90°-kal **balra** forgatjuk, és folytatjuk. Négy állás után a táblázat megtelik.

```plaintext
  1. állás        2. állás        3. állás        4. állás

A###   H...     ####   H...     ##A#   H.G.     #A#A   HAGX
####   ....     ##A#   ..P.     #A#A   .GPE     A###   HGPE
A#A#   O.N.     ###A   O.NE     ####   O.NE     #A##   OTNE
#A##   .L..     A#A#   ALR.     ###A   ALRL     ####   ALRL
```

Az olvasáshoz ugyanez a rács kell: aki megkapja a táblázatot, ugyanígy forgatja, és az ablakokban sorban megjelennek a betűk.

## A forrásfájlok

| fájl | tartalma |
|---|---|
| [`grille.txt`](grille.txt) | a 8×8-as rács: nyolc sor, soronként nyolc karakter. `A`: ablak, `#`: nincs ablak. |
| [`message.txt`](message.txt) | a titkosítandó üzenet egyetlen sorban: angol nagybetűk, szóközök, pontok és vesszők |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `TurningGrilleCLI`.
- Saját osztály `TurningGrille` néven, külön fájlban (`TurningGrille.cs`). A **konstruktora a rács fájljának útvonalát és az üzenetet kapja**. A rács és a titkosított táblázat egy-egy `private` `char[,]` mátrix, az előkészített üzenet kívülről csak olvasható tulajdonság legyen.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## A forgatás

Balra forgatáskor az `r`. sor `c`. eleméből az új mátrix `7 - c`. sorának `r`. eleme lesz:

```plaintext
új rács: üres 8×8-as mátrix
minden sorra (r = 0 … 7)
    minden oszlopra (c = 0 … 7)
        új[7 - c, r] = régi[r, c]
```

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `TurningGrille` osztályt a konstruktorával! A rács beolvasása a konstruktor dolga. |
| 1. | Olvasd be az üzenetet, és írd ki! |
| 2. | Hozz létre egy példányt a ráccsal és az üzenettel, és írd ki a rácsot! |
| 3. | A konstruktor készítse elő az üzenetet: hagyja el a szóközöket, a pontokat és a vesszőket, majd `X`-ekkel egészítse ki 64 karakterre! Írd ki az előkészített üzenetet! |
| 4. | Ha az előkészített üzenet 64 karakternél hosszabb, a konstruktor dobjon `ArgumentException` kivételt `Túl hosszú az üzenet!` szöveggel! Próbáld ki az üzenet kétszer egymás után írt változatával, kapd el a kivételt, és írd ki a szövegét! |
| 5. | **Szabályos-e a rács?** Akkor az, ha a négy állás alatt minden mező **pontosan egyszer** kerül ablak alá. Írj hozzá metódust, amely `bool` értéket ad vissza, és írd ki az eredményt! |
| 6. | Titkosítsd az üzenetet, és írd ki a táblázatot! |
| \* | Szorgalmi: írj metódust, amely a titkosított táblázatból visszafejti az üzenetet! |

## Segítség

- **3. feladat:** a `Replace()` az elhagyáshoz, a `PadRight(64, 'X')` a kiegészítéshez jó.
- **5. feladat:** készíts egy 8×8-as `int[,]` mátrixot csupa nullával. Mind a négy állásban növeld eggyel azokat a mezőket, ahol ablak van. A végén minden mezőben 1-nek kell állnia: a 0 kimaradt mezőt, a 2 felülírt betűt jelent.
- Négy forgatás után a rács újra az eredeti állásban van, ezért az ellenőrzés és a titkosítás egymás után is elvégezhető.
- **6. feladat:** itt a külső ciklus az **oszlop**, a belső a sor. Ha a kettőt felcseréled, másik titkosított szöveget kapsz.

## Minta a kimenethez

```plaintext
1. feladat: Az üzenet:
	I WILL BE AT THE OPERA TONIGHT, BUT WILL MEET YOU FOR DINNER LATER, IF YOU LIKE.
2. feladat: A rács:
	A###A###
	A###A###
	##A###AA
	##A#####
	A###A###
	####A###
	A#A#A#A#
	##A#####
3. feladat: Az előkészített üzenet:
	IWILLBEATTHEOPERATONIGHTBUTWILLMEETYOUFORDINNERLATERIFYOULIKEXXX
4. feladat: Túl hosszú az üzenet!
5. feladat: A rács szabályos.
6. feladat: A titkosított üzenet:
	ITIYTREX
	WEGYTDWN
	AELOULPR
	AOBUBTIE
	IRFOHIXX
	ETHTENLM
	LIEFOIER
	TNAOUKLL
Szorgalmi: Visszafejtve:
	IWILLBEATTHEOPERATONIGHTBUTWILLMEETYOUFORDINNERLATERIFYOULIKEXXX
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2018. májusi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_emelt/e_infoism_18maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A rács és az üzenet az eredeti forráscsomagból való.
