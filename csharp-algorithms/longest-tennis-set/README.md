# A leghosszabb teniszjátszma

**Vizsgaszintű feladat: labdamenetek sorából játékok, a játékokból egy teljes teniszjátszma, saját osztállyal, amely a játék szabályát is ismeri.** Ajánlott idő: 90 perc.

A 2010-es wimbledoni teniszbajnokságon **John Isner** és **Nicolas Mahut** három napon át játszotta minden idők leghosszabb teniszmérkőzését. Csak az utolsó, ötödik játszma több mint nyolc órán át tartott. Ennek a játszmának minden egyes labdamenetét megkaptad egy fájlban: a programod ezekből rakja össze a játékokat, a végeredményt és a játszma érdekességeit.

## A szabály, amennyi a feladathoz kell

- A **játszma** játékokból áll, egy **játék** pedig labdamenetekből. Minden **labdamenetet** az egyik játékos nyer meg.
- Egy játékon belül végig ugyanaz **adogat**, a másik a **fogadó**. A következő játékban szerepet cserélnek, bárki nyert is.
- A játéknak akkor van vége, ha valamelyikük **legalább 4 labdamenetet nyert**, és **legalább 2-vel többet**, mint a másik. A játékot az nyerte, aki több labdamenetet nyert benne.

## A forrásfájl

A [`points.txt`](points.txt) `UTF-8` kódolású, minden sora egyetlen betű: egy labdamenet eredménye. `A`: az **adogató** nyerte, `F`: a **fogadó** nyerte. Fejléce nincs. A játszma első játékában **Isner adogat**. A fájl eleje így olvasható:

| sor | játék | adogat | állás a játékban (adogató : fogadó) |
|---|---|---|---|
| `A` | 1. | Isner | 1 : 0 |
| `F` | 1. | Isner | 1 : 1 |
| `A` | 1. | Isner | 2 : 1 |
| `A` | 1. | Isner | 3 : 1 |
| `A` | 1. | Isner | 4 : 1, vége, Isner nyerte |
| `F` | 2. | Mahut | 0 : 1 |
| `A` | 2. | Mahut | 1 : 1 |

A fájl utolsó sora az utolsó játék utolsó labdamenete, félbehagyott játék tehát nem marad a végén.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `LongestSetCLI`.
- Saját osztály `Game` néven, külön fájlban (`Game.cs`). Egy példánya **egy játék**: tudja, ki adogat, ki fogad, és milyen sorrendben nyertek labdameneteket (például `"FAFAA"`).
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Olvasd be a fájlt egy `List<char>` listába! |
| 1. | Hány labdamenetből állt a játszma? |
| 2. | A labdamenetek hány százalékát nyerte az adogató? Két tizedesjegyre kerekítve írd ki! |
| 3. | Legfeljebb hány labdamenetet nyert **egymás után** az adogató? |
| 4. | Készítsd el a `Game` osztályt! A konstruktora az adogatót, a fogadót és a kezdő állást kapja. Kell bele egy metódus, amely egy új labdamenetet fűz az álláshoz, és egy `IsOver` tulajdonság, amely megmondja, vége van-e a játéknak. Próbáld ki: adogató `Mahut`, fogadó `Isner`, állás `FAFAA`, majd adj hozzá egy `A` labdamenetet! Írd ki az új állást, és azt, hogy vége van-e! |
| 5. | Bontsd játékokra a beolvasott labdameneteket, és tedd őket egy `List<Game>` listába! Hány játékból állt a játszma? |
| 6. | Hány játékot nyert Isner, és hányat Mahut? |
| 7. | Melyik játékban volt a legtöbb labdamenet? Írd ki a játék sorszámát, az adogatót, a labdamenetek számát és a lefolyását! Ha több ilyen is van, elég az első. |
| \* | Szorgalmi: melyik játékokat nyerte a **fogadó**? Nézd meg, hány ilyen volt, és melyik! Ebből kiderül, miért tartott ennyi ideig a játszma. |

## Segítség

- **A 3. feladathoz** két változó kell: a mostani sorozat hossza és az eddigi leghosszabb. `F` után a mostani nulláról indul.
- **A 4. feladat ellenőrzése fejben:** a `FAFAA` állás 3 : 2, tehát még nincs vége. A plusz `A` után 4 : 2, ez már győzelem.
- **Az 5. feladat váza:** hozz létre egy üres állású játékot Isner adogatásával. Menj végig a labdameneteken, és mindegyiket add hozzá az aktuális játékhoz. Ha ettől vége lett, tedd a listába, és kezdj **új `Game` példányt**, amelyben a két játékos szerepet cserél.
- A játékos neve ne szerepeljen feltételként az 5. feladatban: elég az előző játék adogatója és fogadója.

## Minta a kimenethez

```plaintext
1. feladat: Labdamenetek száma: 711
2. feladat: Az adogató nyerte a labdamenetek 79,47%-át.
3. feladat: Az adogató leghosszabb sorozata: 23 labdamenet
4. feladat: A próbajáték:
	Állás: FAFAAA
	Vége van: igen
5. feladat: Játékok száma: 138
6. feladat: Megnyert játékok:
	Isner: 70
	Mahut: 68
7. feladat: A leghosszabb játék: 48. játék
	Adogatott: Mahut
	Labdamenetek: 12 (FFAAAFAFAFAA)
Szorgalmi: A fogadó nyerte:
	138. játék (adogatott: Mahut, nyert: Isner)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2019. októberi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_emelt/e_infoism_19okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A labdamenetek az eredeti forráscsomagból valók.
