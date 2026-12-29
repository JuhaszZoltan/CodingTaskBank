# Szigetvilág

**Középhaladó feladat: rövidített számok feldolgozása a beolvasáskor, számított tulajdonságok és LINQ-lekérdezések rendezéssel és szűréssel.** Ajánlott idő: 60 perc.

Egy társasjáték tervezői kitaláltak egy húsz szigetből álló világot. A szigetek adatait fájlba írták, de siettek: a nagy számokat rövidítették. Írj programot, amely beolvassa a fájlt, a rövidítéseket számmá alakítja, és válaszol a tervezők kérdéseire!

## A forrásfájl

Az [`islands.csv`](islands.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az eleje:

```csv
Nev;Terulet_km2;Nepesseg;Fovaros;Fovaros_nepesseg
Koralia;1240;412e;Kagylóvár;96e
Pálmaföld;385;58e;Kókuszöböl;21e
Viharszirt;62;1840;Világítótorony;730
```

| oszlop | jelentése | típus |
|---|---|---|
| `Nev` | a sziget neve | szöveg |
| `Terulet_km2` | a területe négyzetkilométerben | egész szám |
| `Nepesseg` | a lakosok száma, **rövidítve vagy teljesen kiírva** | egész szám |
| `Fovaros` | a főváros neve | szöveg |
| `Fovaros_nepesseg` | a főváros lakosainak száma, **rövidítve vagy teljesen kiírva** | egész szám |

A rövidítés: ha a szám végén `e` betű áll, az ezret jelent. A `412e` tehát 412 000, az `1840` pedig egyszerűen 1840.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `IslandsCLI`.
- Saját osztály `Island` néven, külön fájlban (`Island.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A népesség már `int` legyen.
- A rövidített számot egyetlen metódus alakítsa át, és a konstruktor kétszer hívja meg.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket LINQ metódusokkal készítsd el. Ha azokat még nem tanultad, ciklussal is mindegyik megoldható. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el az `Island` osztályt! Legyen benne két számított, csak olvasható tulajdonság: `Density`, a népsűrűség (lakos/km²), és `CapitalPercent`, vagyis a lakosság hány százaléka él a fővárosban. Mindkettő valós szám. A `ToString()` felülírása (`override`) a sziget adatait írja ki. Olvasd be a fájlt egy `List<Island>` listába! |
| 1. | Hány sziget van a fájlban? Írd ki az első sziget minden adatát is: ebből kiderül, jó-e a beolvasás. |
| 2. | Hányan élnek a szigetvilágban összesen? |
| 3. | Mennyi **Rumfoltos** népsűrűsége egy tizedesjegyre kerekítve? |
| 4. | Hány lakossal él több a legnépesebb szigeten, mint a másodikon? |
| 5. | Melyik a **harmadik** legnépesebb sziget, és hányan lakják? |
| 6. | Mely szigeteken él a lakosság **több mint 40%-a** a fővárosban? Írd ki a nevüket és a százalékot egy tizedesjegyre kerekítve, a százalék szerint csökkenő sorrendben! |
| 7. | Kérj be egy területet, és írd ki, hány sziget van, amelyik legalább ekkora, és közülük melyik a legsűrűbben lakott! Ha nincs ekkora sziget, azt írd ki! |

## Segítség

- Szöveg végének vizsgálata: `text.EndsWith("e")`. A betű eltávolítása: `text.Replace("e", "")`.
- Két egész szám osztása egész számot ad. A népsűrűséghez és a százalékhoz az egyiket alakítsd `double` típusúvá: `(double)Population / Area`.
- Ha a listát egyszer rendezed népesség szerint, a 4. és az 5. feladat már csak indexelés.

## Minta a kimenethez

A 7. feladatnál a `3000` értéket írtuk be:

```plaintext
1. feladat: Szigetek száma: 20, az első:
	Koralia: 1240 km², 412000 lakos (332,3 fő/km²), fővárosa Kagylóvár (96000 lakos)
2. feladat: A szigetvilág lakossága: 5968905 fő
3. feladat: Rumfoltos népsűrűsége: 80,1 fő/km²
4. feladat: A két legnépesebb sziget lakosságának különbsége: 570000 fő
5. feladat: A harmadik legnépesebb sziget: Kompasz (890000 fő)
6. feladat: Szigetek, ahol a lakosság több mint 40%-a a fővárosban él:
	Sószirt: 100,0%
	Csendes-atoll: 74,6%
	Holdsziget: 68,5%
7. feladat: Legalább mekkora legyen a sziget? (km²) 3000
	4 ilyen sziget van, közülük a legsűrűbben lakott: Kompasz (216,0 fő/km²)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A 7. feladatnál `10000`-et beírva nincs ekkora sziget.

## Forrás

Az ötlet a 2023. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_kozep/k_infoism_23okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
