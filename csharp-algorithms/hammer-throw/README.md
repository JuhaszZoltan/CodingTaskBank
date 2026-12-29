# Kalapácsvetés

**Vizsgaszintű feladat: szám, rontott és kihagyott kísérlet egy oszlopban, két adat egy mezőben, és a döntősök listája új fájlba.** Ajánlott idő: 90 perc.

A 2012-es londoni olimpián a férfi kalapácsvetést **Pars Krisztián** nyerte. A döntőt két nappal korábban selejtező előzte meg: negyvenegy versenyző dobott két csoportban, és a legjobb tizenkettő jutott tovább. Írj programot, amely a selejtező eredményeiből megmondja, ki volt a legjobb, és elkészíti a döntősök listáját!

## A forrásfájl

A [`qualification.txt`](qualification.txt) `UTF-8` kódolású, pontosvesszővel (`;`) tagolt, az első sora fejléc. Az eleje:

```plaintext
Nev;Csoport;NemzetEsKod;D1;D2;D3
A. G. Kruger;B;Egyesült Államok (USA);X;72,13;X
Alekszej Zagornij;B;Oroszország (RUS);71,02;72,52;X
Alexander Smith;A;Nagy-Britannia (GBR);72,59;74,71;73,21
```

| oszlop | jelentése |
|---|---|
| `Nev` | a versenyző neve (nincs két azonos nevű) |
| `Csoport` | a selejtező csoportja: `A` vagy `B` |
| `NemzetEsKod` | a nemzet neve, utána szóköz és zárójelben a hárombetűs kódja |
| `D1`, `D2`, `D3` | a három dobás, lásd lent |

Egy dobás háromféle lehet:

- **szám**: érvényes dobás hossza méterben, két tizedesjeggyel, **a tizedesjel vessző**;
- `X`: rontott kísérlet;
- `-`: a versenyző már nem dobott, mert egy korábbi, 78 méternél nagyobb dobásával biztosan döntős volt.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `HammerThrowCLI`.
- Saját osztály `Athlete` néven, külön fájlban (`Athlete.cs`), angol nevű tagokkal. A **konstruktora a fájl egy sorát kapja**. A nemzet neve és a kódja **két külön tulajdonság** legyen, a három dobás pedig egy `double[]` tömb.
- A rontott kísérlet értéke `-1`, a kihagyotté `-2` legyen a tömbben. Adj nekik beszédes nevű konstanst, hogy a programban ne kelljen `-1`-et és `-2`-t írnod!
- A `Result` tulajdonság a versenyző legjobb dobását adja vissza.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. A döntősök listája is ide kerüljön.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el az `Athlete` osztályt, és olvasd be a fájlt egy `List<Athlete>` listába! |
| 1. | Hány versenyző indult a selejtezőben? |
| 2. | Hányan nem dobtak már harmadszor, mert egy nagy dobással addigra továbbjutottak? |
| 3. | Kinek nem volt **egyetlen érvényes dobása** sem? Írd ki a nevét és a nemzete kódját! |
| 4. | Ki dobta a selejtező legnagyobb dobását? Írd ki a nevét, a nemzetét, a csoportját, mind a három dobását a fájlban látható alakban, és az eredményét! |
| 5. | Csoportonként hány versenyző volt, és mennyi az eredményeik átlaga? Akinek nincs érvényes dobása, azt az átlagba ne számítsd bele! |
| 6. | Melyik nemzetnek volt három versenyzője a selejtezőben, és kik ők? |
| 7. | Készítsd el a `finalists.txt` fájlt a **tizenkét legjobb** versenyzővel, eredmény szerint csökkenő sorrendben! Az első sora fejléc legyen, utána soronként: `helyezés;név;csoport;nemzet;kód;D1;D2;D3;eredmény`. A konzolra a tizenkettedik versenyző nevét és eredményét írd ki. |

## Segítség

- **Egy dobás átalakítása** jó hely egy külön metódusnak: kapja meg a szöveget, és adja vissza a számot. A `switch` kifejezés itt nagyon olvasható.
- **A nemzet szétvágása:** keresd meg a `(` helyét az `IndexOf()` metódussal. Előtte a szóköz és a név, utána három betű a kód. Vigyázz, a nemzet neve is állhat több szóból.
- Mivel a rontott és a kihagyott kísérlet negatív, a legjobb dobás egyszerűen a tömb legnagyobb eleme. Ha az is `-1`, nem volt érvényes dobás.
- A 4. és a 7. feladathoz jól jön, ha az osztály az eredeti dobásokat szövegként is megőrzi, mert a `-1`-ből már nem látszik, hogy a fájlban `X` állt.

## Minta a kimenethez

```plaintext
1. feladat: Versenyzők száma: 41
2. feladat: A harmadik dobás előtt továbbjutott: 3 versenyző
3. feladat: Egyetlen érvényes dobása sem volt:
	Artem Rubanko (UKR)
	James Steacy (CAN)
	Paweł Fajdek (POL)
4. feladat: A selejtező legjobbja:
	Pars Krisztián, Magyarország (HUN), B csoport
	Dobások: 77,11;79,37;-
	Eredmény: 79,37 m
5. feladat: Csoportonként:
	A csoport: 20 versenyző, az eredmények átlaga 73,51 m
	B csoport: 21 versenyző, az eredmények átlaga 72,60 m
6. feladat: Három versenyzőt indító nemzetek:
	Franciaország: Jerome Bortoluzzi, Nicolas Figère, Quentin Bigot
	Ukrajna: Artem Rubanko, Olekszandr Drihol, Olekszij Szokirszkij
7. feladat: 12 döntős a finalists.txt fájlba írva, az utolsó: Valerij Szvjatoha (74,69 m)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `finalists.txt` első három sora:

```plaintext
Helyezes;Nev;Csoport;Nemzet;Kod;D1;D2;D3;Eredmeny
1;Pars Krisztián;B;Magyarország;HUN;77,11;79,37;-;79,37
2;Murofusi Kódzsi;A;Japán;JPN;77,18;78,48;-;78,48
```

## Forrás

A 2021. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_emelt/e_infoism_21maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. Az eredmények az eredeti forráscsomagból valók, egy elírást javítottunk bennük.
