# Nobel-díjasok

**Középhaladó feladat: valódi adatok beolvasása saját osztályba, összetett mező szétbontása, háromféle válasz egy bekért évre, és két csoportosítás (`GroupBy`).** Ajánlott idő: 75 perc.

A Nobel-díjat 1901 óta adják át. A mellékelt fájl negyvenhat díj adatait tartalmazza, 1901 és 2004 közöttieket. Ez **válogatás**, nem a teljes lista: a legismertebb tudósok, írók és békeharcosok mellett több magyar vagy magyar származású díjazott is szerepel benne. Írj programot, amely a fájl alapján válaszol a kérdésekre!

## A forrásfájl

A [`laureates.csv`](laureates.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az eleje:

```csv
Ev;Dij;Nev;Elt
1901;fizikai;Wilhelm Conrad Röntgen;1845-1923
1903;fizikai;Henri Becquerel;1852-1908
1903;fizikai;Pierre Curie;1859-1906
```

| oszlop | jelentése | típus |
|---|---|---|
| `Ev` | melyik évi díjat kapta | egész szám |
| `Dij` | `fizikai`, `kémiai`, `orvosi`, `irodalmi` vagy `béke` | szöveg |
| `Nev` | a díjazott neve | szöveg |
| `Elt` | a születés és a halálozás éve, **kötőjellel** összekapcsolva | két egész szám |

Aki két díjat is kapott, az két sorban szerepel. Az életkort mindenhol az évszámok különbségével számold: aki 1890-ben született, az 1915-ben 25 éves.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `NobelPrizesCLI`.
- Saját osztály `Laureate` néven, külön fájlban (`Laureate.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A születés és a halálozás éve külön, `int` típusú tulajdonság legyen.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Laureate` osztályt! Legyen benne két számított, csak olvasható tulajdonság: `AgeAtAward` (hány éves volt a díj évében) és `LifeSpan` (hány évet élt). A `ToString()` felülírása (`override`) minden adatot írjon ki. Olvasd be a fájlt egy `List<Laureate>` listába! |
| 1. | Hány díj adata szerepel a fájlban? |
| 2. | Átlagosan hány évesek voltak az **irodalmi** díjasok a díj évében? Egy tizedesjegyre kerekítve írd ki! |
| 3. | Ki volt a legfiatalabb díjazott, és hány éves volt? |
| 4. | Kik éltek **90 évnél tovább**? A leghosszabb életűvel kezdd, egyforma életkornál a név döntsön! Mindenki csak egyszer szerepeljen, az is, akinek két díja van. |
| 5. | Kérj be egy évszámot! Ha abból az évből nincs adat, írd ki, hogy nincs. Ha egy díjazott van, írd ki minden adatát. Ha több, írd ki, hányan vannak, és sorold fel a nevüket! |
| 6. | Díjanként hány sor van a fájlban? Darabszám szerint csökkenő sorrendben írd ki, egyenlőségnél a díj neve szerint ábécérendben! |
| 7. | Kik szerepelnek **kétszer** a fájlban? Írd ki a nevüket, és azt, melyik évben melyik díjat kapták! |

## Segítség

- A `t[3].Split('-')` az `1867-1934` szövegből két darabot készít.
- Ismétlődés kiszűrése egy tulajdonság alapján: `DistinctBy(l => l.Name)`.
- A `GroupBy` eredménye csoportokból áll: a csoport neve a `Key`, az elemein pedig ugyanúgy használhatod a LINQ metódusait (`Count`, `Select`), mint egy listán. A csoportokat szűrni is lehet: `Where(g => g.Count() > 1)`.

## Minta a kimenethez

Az 5. feladatnál az `1903` évet írtuk be:

```plaintext
1. feladat: Beolvasott díjak: 46
2. feladat: Az irodalmi díjasok átlagéletkora a díj évében: 55,5 év
3. feladat: A legfiatalabb díjazott: William Lawrence Bragg, 25 éves
4. feladat: 90 évnél tovább élt:
	Rita Levi-Montalcini: 103 év
	Frederick Sanger: 95 év
	Linus Pauling: 93 év
	Szent-Györgyi Albert: 93 év
	Wigner Jenő: 93 év
5. feladat: Melyik év érdekel? 1903
	3 díjazott: Henri Becquerel, Pierre Curie, Marie Curie
6. feladat: Díjak száma kategóriánként:
	fizikai: 14
	kémiai: 11
	irodalmi: 8
	orvosi: 8
	béke: 5
7. feladat: Kétszer is szerepel:
	Marie Curie: 1903 (fizikai), 1911 (kémiai)
	Linus Pauling: 1954 (kémiai), 1962 (béke)
	John Bardeen: 1956 (fizikai), 1972 (fizikai)
	Frederick Sanger: 1958 (kémiai), 1980 (kémiai)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az 5. feladatot próbáld ki még két évszámmal: 1937-ben egy díjazott van (Szent-Györgyi Albert), 1950-ből nincs adat.

## Forrás

Az ötlet a 2021. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_kozep/k_infoism_21okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
