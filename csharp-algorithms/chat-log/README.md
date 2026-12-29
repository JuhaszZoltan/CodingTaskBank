# Csevegések naplója

**Haladó feladat: időpontok és időtartamok, két fájl összevetése, és a leghosszabb csend megkeresése egymást átfedő beszélgetések között.** Ajánlott idő: 90 perc.

Egy e-sport-egyesület tagjai online találkozón csevegtek egymással. Egy program 15 órától naplózta, ki kivel, mettől meddig beszélgetett; egy ember egyszerre több csevegésben is részt vehetett. Írj programot, amely megmondja, kik beszéltek a legtovább, ki nem beszélt senkivel, és mikor volt a leghosszabb csend!

## A forrásfájlok

A [`members.txt`](members.txt) az egyesület tagjainak neve, soronként egy, mindegyik csak egyszer szerepel. A [`chats.txt`](chats.txt) a beszélgetések naplója, pontosvesszővel (`;`) tagolva, az első sora fejléc. Mindkettő `UTF-8` kódolású. A napló eleje:

```plaintext
Kezdet;Veg;Kezdemenyezo;Fogado
21.09.27-15:00:37;21.09.27-15:04:19;Marci;Krisztián
21.09.27-15:01:33;21.09.27-15:02:46;Dénes;Andrea
21.09.27-15:01:38;21.09.27-15:05:59;Tibor;Marci
```

| oszlop | jelentése |
|---|---|
| `Kezdet`, `Veg` | a beszélgetés eleje és vége, `ÉÉ.HH.NN-ÓÓ:PP:MM` alakban (az évszám két számjegy) |
| `Kezdemenyezo` | aki a beszélgetést indította |
| `Fogado` | a másik résztvevő |

> **Figyelj:** a sorok **nagyjából** a kezdés sorrendjében állnak, de nem mindenhol. Ahol a sorrend számít, előbb rendezz! A beszélgetések egy része éjfél után ért véget.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `ChatLogCLI`.
- Saját osztály `Chat` néven, külön fájlban (`Chat.cs`), angol nevű tagokkal. A **konstruktora a fájl egy sorát kapja**. A kezdet és a vég `DateTime`, a hossz `TimeSpan` típusú legyen.
- A két forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Chat` osztályt! Olvasd be a beszélgetéseket egy `List<Chat>` listába, a tagok nevét egy tömbbe vagy listába! |
| 1. | Hány tagja van az egyesületnek, és hány beszélgetés szerepel a naplóban? |
| 2. | Melyik volt a leghosszabb beszélgetés? Írd ki a két résztvevőt, a kezdetét, a végét, és a hosszát **másodpercben**! |
| 3. | Kérd be egy tag nevét, és írd ki, összesen mennyi ideig beszélgetett, `óra:perc:másodperc` alakban! Mindegy, hogy ő kezdeményezte-e. Ha nincs ilyen nevű tag, vagy nem beszélgetett, az eredmény `00:00:00`. |
| 4. | Kik azok a tagok, akik **senkivel nem** beszélgettek? |
| 5. | Mikor volt a leghosszabb **csend**, amikor senki nem beszélgetett? A naplózás 2021. szeptember 27-én 15:00:00-kor indult, a csend tehát akár ekkor is kezdődhetett. Írd ki a kezdetét, a végét és a hosszát! |
| \* | Szorgalmi: legfeljebb hány beszélgetés folyt **egyszerre**, és mikor érte el először ezt a számot? |

## Segítség

- **Dátum beolvasása:** `DateTime.ParseExact(szöveg, "yy.MM.dd-HH:mm:ss", CultureInfo.InvariantCulture)`. A `CultureInfo` a `System.Globalization` névtérben van.
- Két `DateTime` különbsége `TimeSpan`. Másodpercben a `TotalSeconds` adja meg, a `Seconds` csak a 0 és 59 közötti rész.
- `TimeSpan` kiírása vezető nullákkal: `{total:hh\\:mm\\:ss}`. Ez 24 óra alatt jó, itt ennyi elég.
- **Az 5. feladat a legnehezebb.** Nem elég a szomszédos sorokat összehasonlítani, mert egy korábban kezdődött, hosszú beszélgetés még tarthat:

```plaintext
1.  ├───────────────────────────┤
2.      ├────┤
3.                 ├────┤                 a 2. és a 3. között nincs csend, mert az 1. még tart
4.                                   ├──────┤
                                └────┘  ez itt csend
```

  Rendezd a beszélgetéseket a kezdetük szerint, és jegyezd meg az eddigi **legkésőbbi véget**. Csend akkor van, ha a következő beszélgetés ennél később kezdődik.
- **Szorgalmi:** a párhuzamos beszélgetések száma csak akkor nőhet, amikor egy új elkezdődik. Elég tehát a kezdő időpontokat megvizsgálni.

## Minta a kimenethez

```plaintext
1. feladat: Tagok száma: 21, beszélgetések száma: 550
2. feladat: A leghosszabb beszélgetés:
	Kezdeményező: Kata, fogadó: Erzsi
	Kezdete: 2021.09.27. 19:58:23
	Vége: 2021.09.27. 20:59:27
	Hossza: 3664 másodperc
3. feladat: Kérem egy tag nevét: Anna
	Összesen: 04:42:50
4. feladat: Senkivel nem beszélgetett:
	Mária
	Edit
5. feladat: A leghosszabb csend:
	Kezdete: 2021.09.27. 18:40:47
	Vége: 2021.09.27. 18:44:10
	Hossza: 00:03:23
Szorgalmi: Egyszerre legfeljebb 11 beszélgetés folyt, először ekkor: 2021.09.27. 17:10:59
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2022. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_emelt/e_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A napló és a nevek az eredeti forráscsomagból valók.
