# Városi Bringa

**Hosszú, haladó feladatsor: összetett feltételek, többszintű rendezés, csoportszűrés és állomásonkénti statisztika LINQ-kal.** Ajánlott idő: 150 perc.

Ebben a feladatban egy budapesti közbringa-rendszer, a **Városi Bringa** egyhetes kölcsönzési naplójával kell dolgoznod. A szolgáltató hat állomásán négyféle kerékpárt lehet kölcsönözni, bérlettel vagy alkalmi jeggyel. Az üzemeltető szeretné tudni, mely állomások és kerékpártípusok a legkeresettebbek, mennyi bevétel jött be, és hogyan használják az ügyfelek a kerékpárokat. Írj programot, amely megválaszolja a kérdéseit!

## A forrásfájl

A [`bike_rentals.csv`](bike_rentals.csv) vesszővel (`,`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
Id,Allomas,Tipus,Ugyfel,Nap,Perc,Tav_Km,Dij_HUF,Ertekeles
1,Széll Kálmán tér,Városi,Bérletes,szerda,140,19.0,2960,3
2,Széll Kálmán tér,Gyerek,Alkalmi,vasárnap,80,6.5,1300,5
3,Batthyány tér,Tandem,Alkalmi,csütörtök,65,8.5,3650,3
```

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | egész szám |
| `Allomas` | az indulás állomása | szöveg |
| `Tipus` | a kerékpár típusa: `Városi`, `Elektromos`, `Gyerek` vagy `Tandem` | szöveg |
| `Ugyfel` | az ügyfél típusa: `Bérletes` vagy `Alkalmi` | szöveg |
| `Nap` | a hét napja, kisbetűvel (`hétfő` … `vasárnap`) | szöveg |
| `Perc` | a kölcsönzés hossza percben | egész szám |
| `Tav_Km` | a megtett táv kilométerben, **a tizedesjel pont** | valós szám |
| `Dij_HUF` | a díj forintban | egész szám |
| `Ertekeles` | az ügyfél értékelése (1–5) | egész szám |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `BikeRentalCLI`.
- Saját osztály `Rental` néven, külön fájlban (`Rental.cs`), angol nevű tulajdonságokkal. A `ToString()` felülírásával (`override`) minden adatot írjon ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 1. | Határozd meg és írd ki, hány kölcsönzés szerepel a naplóban! |
| 2. | Írd ki, hány kölcsönzés tartott legalább 2 órát! |
| 3. | Határozd meg és írd ki egész mondatban, igaz-e, hogy minden kölcsönzés díja 10 000 Ft alatt van! |
| 4. | Írd ki a leghosszabb távú kölcsönzés adatait! |
| 5. | Írd ki az elektromos kerékpárok átlagos kölcsönzési díját egész forintra kerekítve! |
| 6. | Írd ki a legrövidebb ideig tartó gyerekbicikli-kölcsönzés adatait! |
| 7. | Írd ki az első olyan kölcsönzés adatait, amely a „Batthyány tér” állomásról indult, elektromos kerékpárral, alkalmi ügyfél kölcsönözte, és 30 percnél rövidebb ideig tartott! Ha nincs ilyen kölcsönzés, a program hiba nélkül a „Nincs ilyen kölcsönzés.” üzenetet írja ki. |
| 8. | Írd ki az első olyan tandemkölcsönzés adatait, amely hétvégén (szombaton vagy vasárnap) a „Kálvin tér” állomásról indult, és 5-ös értékelést kapott! Ha nincs ilyen kölcsönzés, a program hiba nélkül a „Nincs ilyen kölcsönzés.” üzenetet írja ki. |
| 9. | Írd ki az állomások nevét ismétlődés nélkül, ábécérendben, vesszővel elválasztva! |
| 10. | Díj szerint csökkenő sorrendben írd ki a 4., 5. és 6. helyen álló kölcsönzés azonosítóját, állomását, típusát és díját! |
| 11. | Írd ki a bérletes ügyfelek 5 leghosszabb ideig tartó kölcsönzésének azonosítóját, időtartamát, távját és állomását! Azonos időtartam esetén a hosszabb távú kerüljön előre. |
| 12. | Kérd be egy állomás nevét, majd írd ki az onnan indult kölcsönzések időtartamát, kerékpártípusát és napját, időtartam szerint növekvő sorrendben! Ha a megadott állomásról nem volt kölcsönzés, ezt jelezze a program! |
| 13. | Írd ki kerékpártípusonként a kölcsönzések számát, darabszám szerint csökkenő, azonos darabszám esetén típusnév szerint ábécérendben! |
| 14. | Írd ki naponként a bevételt (a díjak összegét), bevétel szerint csökkenő sorrendben! |
| 15. | Írd ki ábécérendben azoknak az állomásoknak a nevét és kölcsönzéseik számát, ahonnan legalább 15 kölcsönzés indult! |
| 16. | Írd ki, a hét melyik napján volt a legtöbb kölcsönzés, és hány! |
| 17. | Írd ki, melyik kerékpártípus kapta a legjobb átlagos értékelést, és mennyit (két tizedesjegyre)! |
| 18. | Készíts állomásonkénti statisztikát! Állomásonként írd ki az állomás nevét, a kölcsönzések számát, az összes kölcsönzési időt óra és perc alakban, az átlagos távot egy tizedesjegyre, a bevételt, a bérletes kölcsönzések számát, valamint a leghosszabb ideig tartó kölcsönzés azonosítóját és időtartamát! Az állomások bevétel szerint csökkenő sorrendben jelenjenek meg. |

**Szorgalmi feladatok:**

- 19\. A 12. feladatban a program fogadja el az állomás nevét kis- és nagybetűtől függetlenül, a felesleges szóközöket levágva is (például `  kálvin TÉR `).
- 20\. Írd ki kerékpártípusonként és azon belül ügyféltípusonként az átlagos díjat egész forintra kerekítve (például `Elektromos / Bérletes: … Ft`)!

## Minta a kimenethez

```plaintext
 1. feladat: Kölcsönzések száma: 100 db
 2. feladat: Legalább 2 órás kölcsönzések: 24 db
 3. feladat: Nem igaz, hogy minden kölcsönzés díja 10 000 Ft alatt van.
 4. feladat: A leghosszabb távú kölcsönzés:
        [91] Móricz Zsigmond körtér, szombat: Elektromos (Alkalmi)
             196 perc, 53,8 km, díj: 9 120 Ft, értékelés: 4
 5. feladat: Elektromos kerékpárok átlagdíja: 4 361 Ft
 6. feladat: A legrövidebb gyerekbicikli-kölcsönzés:
        [13] Örs vezér tere, vasárnap: Gyerek (Alkalmi)
             7 perc, 0,6 km, díj: 205 Ft, értékelés: 5
 7. feladat: Az első ilyen kölcsönzés:
        [20] Batthyány tér, péntek: Elektromos (Alkalmi)
             24 perc, 4,2 km, díj: 1 380 Ft, értékelés: 4
 8. feladat: Nincs ilyen kölcsönzés.
 9. feladat: Állomások: Batthyány tér, Kálvin tér, Móricz Zsigmond körtér, Nyugati pályaudvar, Örs vezér tere, Széll Kálmán tér
10. feladat: A 4–6. legdrágább kölcsönzés:
        - [61] Széll Kálmán tér, Elektromos: 7 905 Ft
        - [9] Móricz Zsigmond körtér, Elektromos: 7 725 Ft
        - [94] Batthyány tér, Tandem: 7 350 Ft
11. feladat: A bérletesek 5 leghosszabb kölcsönzése:
        - [64] 140 perc, 33,9 km (Kálvin tér)
        - [1] 140 perc, 19,0 km (Széll Kálmán tér)
        - [39] 136 perc, 15,1 km (Széll Kálmán tér)
        - [15] 130 perc, 20,3 km (Kálvin tér)
        - [98] 124 perc, 21,8 km (Örs vezér tere)
12. feladat: Add meg egy állomás nevét: Kálvin tér
        -  23 perc  Gyerek     szombat
        -  45 perc  Városi     vasárnap
        -  64 perc  Városi     vasárnap
        -  75 perc  Tandem     péntek
        -  78 perc  Gyerek     kedd
        -  85 perc  Tandem     szombat
        - 110 perc  Városi     szombat
        - 115 perc  Városi     vasárnap
        - 116 perc  Városi     kedd
        - 121 perc  Tandem     szombat
        - 130 perc  Városi     péntek
        - 131 perc  Tandem     szerda
        - 140 perc  Elektromos csütörtök
        - 188 perc  Elektromos vasárnap
        - 192 perc  Tandem     szombat
13. feladat: Kölcsönzések típusonként:
        - Városi       34 db
        - Elektromos   30 db
        - Gyerek       18 db
        - Tandem       18 db
14. feladat: Bevétel naponként:
        - szombat       92 225 Ft
        - péntek        73 720 Ft
        - vasárnap      50 595 Ft
        - szerda        30 900 Ft
        - csütörtök     19 875 Ft
        - hétfő         14 610 Ft
        - kedd          13 670 Ft
15. feladat: Legalább 15 kölcsönzés: Batthyány tér (20), Kálvin tér (15), Nyugati pályaudvar (18), Széll Kálmán tér (22)
16. feladat: A legtöbb kölcsönzés napja: szombat (31 db)
17. feladat: A legjobb átlagos értékelés: Tandem (4,00)
18. feladat: Állomásonkénti statisztika:
        Széll Kálmán tér: 22 kölcsönzés, 31 óra 10 perc, átlagosan 15,1 km, bevétel 64 610 Ft
             ebből bérletes: 8 db
             leghosszabb: [61] 169 perc
        Kálvin tér: 15 kölcsönzés, 26 óra 53 perc, átlagosan 17,0 km, bevétel 60 380 Ft
             ebből bérletes: 6 db
             leghosszabb: [22] 192 perc
        ...
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A 12. feladat mintája a „Kálvin tér” bemenethez tartozik, a 18. feladatnál a minta csak az első két állomást mutatja.
