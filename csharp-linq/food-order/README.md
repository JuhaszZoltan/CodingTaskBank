# Falatfutár

**Vizsgaszintű, hosszabb feladatsor: szűrés dátumra és bekért adatra, csoportosítás (`GroupBy`) és az eredmény kiírása fájlba.** Ajánlott idő: 90 perc.

Ebben a feladatban a **Falatfutár** ételkiszállító két hétnyi rendelésével kell dolgoznod. A cég öt étteremmel áll kapcsolatban; a vezetőség szeretné tudni, mennyi bevétel jött be, mely éttermek és kategóriák a legnépszerűbbek, és mely rendeléseknél volt túl hosszú a kiszállítás. Írj programot, amely megválaszolja a kérdéseket!

## A forrásfájl

Az [`orders.csv`](orders.csv) **pontosvesszővel** (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
Azonosito;Etterem;Kategoria;Datum;Osszeg;Perc;Ertekeles
1001;Gulyás Csárda;Magyaros;2026.11.23.;9120;55;5
1002;Wok Expressz;Ázsiai;2026.11.23.;10380;25;5
1003;Wok Expressz;Ázsiai;2026.11.23.;4160;52;3
```

| oszlop | jelentése | típus |
|---|---|---|
| `Azonosito` | a rendelés azonosítója | egész szám |
| `Etterem` | az étterem neve | szöveg |
| `Kategoria` | `Pizza`, `Burger`, `Ázsiai`, `Magyaros` vagy `Desszert` | szöveg |
| `Datum` | a rendelés napja (`ÉÉÉÉ.HH.NN.`) | dátum |
| `Osszeg` | a rendelés összege forintban | egész szám |
| `Perc` | a kiszállítás ideje percben | egész szám |
| `Ertekeles` | a vásárló értékelése (1–5) | egész szám |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `FoodOrderCLI`.
- Saját osztály `Order` néven, külön fájlban (`Order.cs`), angol nevű tulajdonságokkal. A `ToString()` felülírásával (`override`) minden adatot írjon ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. Ugyanide kerüljön a 15. feladat kimeneti fájlja is.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

**Tanácsok:**

- A szöveges értéket (étterem, kategória) a fájlból másold ki, ne gépeld.
- A határon lévő adatot mindig nézd meg: a „legalább” és a „hosszabb” nem ugyanaz.
- A 8. feladatot egy létező és egy nem létező névvel is próbáld ki.

## Feladatok

| # | feladat |
|---|---|
| 1. | Határozd meg és írd ki, hány rendelés szerepel a fájlban! |
| 2. | Írd ki a rendelések összértékét! |
| 3. | Írd ki az átlagos kiszállítási időt egy tizedesjegyre kerekítve! |
| 4. | Írd ki a legnagyobb összegű rendelés adatait! |
| 5. | Határozd meg, volt-e 60 percnél hosszabb kiszállítás, és az eredményt egész mondatban írd ki! |
| 6. | Hány rendelés érkezett 2026. december 1. és december 6. között (mindkét napot beleértve)? |
| 7. | Írd ki az 5-ös értékelést kapott rendelések közül a legkisebb összegű adatait! |
| 8. | Kérd be egy étterem nevét, majd írd ki, hány rendelése volt és mennyi az összértékük! Ha ilyen nevű étterem nincs, a program hiba nélkül a „Nincs ilyen étterem.” üzenetet írja ki. |
| 9. | Írd ki a 3 leggyorsabban kiszállított rendelés azonosítóját, éttermét és kiszállítási idejét! |
| 10. | Írd ki a desszertrendelések azonosítóját, éttermét és összegét, összeg szerint csökkenő sorrendben! |
| 11. | Kategóriánként írd ki a rendelések számát és összértékét, darabszám szerint csökkenő sorrendben! |
| 12. | Éttermenként írd ki a rendelések átlagos értékelését két tizedesjegyre kerekítve, az átlag szerint csökkenő sorrendben! |
| 13. | Melyik napon érkezett a legtöbb rendelés? Írd ki a napot, a rendelések számát és összértékét! |
| 14. | Írd ki azoknak az éttermeknek a nevét, ahol legalább 2 rendelés kapott 5-ös értékelést, és mellé az 5-ös értékelések számát, az étterem neve szerint ábécérendben! |
| 15. | Írd a `kesesek.txt` fájlba azokat a rendeléseket, amelyeknél a kiszállítás legalább 45 percig tartott, soronként a rendelés azonosítóját, éttermét és a kiszállítási időt pontosvesszővel elválasztva! A képernyőre írd ki, hány rendelés került a fájlba! |
| \* | Szorgalmi: éttermenként írd ki a legnagyobb összegű rendelés azonosítóját, kategóriáját és összegét, az étterem neve szerint ábécérendben! |

## Minta a kimenethez

```plaintext
 1. feladat: Rendelések száma: 36 db
 2. feladat: Összes bevétel: 210 350 Ft
 3. feladat: Átlagos kiszállítási idő: 38,7 perc
 4. feladat: A legdrágább rendelés:
        #1011 Burger Bázis (Burger), 2026.11.27., 15 890 Ft, 29 perc, értékelés: 5
 5. feladat: Nem volt 60 percnél hosszabb kiszállítás.
 6. feladat: December 1. és 6. között 11 rendelés érkezett.
 7. feladat: A legolcsóbb 5-ös értékelésű rendelés:
        #1019 Gulyás Csárda (Desszert), 2026.11.27., 1 720 Ft, 28 perc, értékelés: 5
 8. feladat: Add meg egy étterem nevét: Wok Expressz
        6 rendelés, összesen 50 000 Ft
 9. feladat: A 3 leggyorsabb kiszállítás:
        #1028 Bella Napoli: 18 perc
        #1024 Burger Bázis: 20 perc
        #1018 Wok Expressz: 21 perc
10. feladat: Desszertrendelések összeg szerint csökkenően:
        #1017 Bella Napoli    3 990 Ft
        #1031 Bella Napoli    3 780 Ft
        #1036 Bella Napoli    3 730 Ft
        #1020 Gulyás Csárda   3 340 Ft
        #1005 Burger Bázis    3 180 Ft
        #1006 Bella Napoli    3 150 Ft
        #1033 Bella Napoli    2 940 Ft
        #1024 Burger Bázis    1 910 Ft
        #1019 Gulyás Csárda   1 720 Ft
        #1021 Burger Bázis    1 580 Ft
11. feladat: Kategóriánként:
        Ázsiai    12 db   98 150 Ft
        Desszert  10 db   29 320 Ft
        Burger     7 db   41 240 Ft
        Pizza      4 db   21 920 Ft
        Magyaros   3 db   19 720 Ft
12. feladat: Éttermenkénti átlagos értékelés:
        Gulyás Csárda  4,00
        Bella Napoli   3,89
        Burger Bázis   3,80
        Szusi Sziget   3,50
        Wok Expressz   3,17
13. feladat: Napi forgalom (a legtöbb rendelés napja):
        2026.11.27.: 9 rendelés, 67 740 Ft
14. feladat: Éttermek, ahol legalább 2 rendelés 5-ös értékelést kapott:
        Bella Napoli (4)
        Burger Bázis (4)
        Gulyás Csárda (2)
15. feladat: A kesesek.txt fájlba 12 rendelés került.
Szorgalmi: Éttermenként a legdrágább rendelés:
        Bella Napoli   #1032 Pizza 6 290 Ft
        Burger Bázis   #1011 Burger 15 890 Ft
        Gulyás Csárda  #1001 Magyaros 9 120 Ft
        Szusi Sziget   #1013 Ázsiai 11 190 Ft
        Wok Expressz   #1018 Ázsiai 11 860 Ft
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A 8. feladat mintája a „Wok Expressz” bemenethez tartozik.
