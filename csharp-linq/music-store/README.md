# Hangtár zeneáruház

**Vizsgaszintű feladat, középpontban a csoportosítással: `GroupBy`, összegek, átlagok és csoportonkénti legjobbak LINQ-kal.** Ajánlott idő: 70 perc.

A **Hangtár** zeneáruház harminc album eladási adatait gyűjtötte össze. A tulajdonos tudni szeretné, melyik kiadótól hány albumot tart, melyik műfaj fogy a legjobban, és melyik kiadónak mi a legsikeresebb lemeze. Írj programot, amely megválaszolja a kérdéseit!

## A forrásfájl

Az [`albums.csv`](albums.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az első pár sor:

```csv
Cim;Eloado;Kiado;Mufaj;Megjelenes;Ar;Eladott;Ertekeles
Szélcsend;Papírsárkány;Ritmusgyár;Pop;2018-11-09;4490;34800;4.2
Visszhang;Hajnali Villamos;Visszhang Records;Pop;2025-10-10;6490;15200;3.6
Csendes reggel;Hajnali Villamos;Kékhang Kiadó;Pop;2021-03-12;5490;18300;4.2
```

| oszlop | jelentése | típus |
|---|---|---|
| `Cim` | az album címe | szöveg |
| `Eloado` | az előadó (együttes) neve | szöveg |
| `Kiado` | a kiadó neve | szöveg |
| `Mufaj` | `Pop`, `Rock`, `Jazz`, `Elektronikus` vagy `Népzene` | szöveg |
| `Megjelenes` | a megjelenés napja (`ÉÉÉÉ-HH-NN`) | dátum |
| `Ar` | az album ára forintban | egész szám |
| `Eladott` | az eladott példányok száma | egész szám |
| `Ertekeles` | a vásárlók átlagos értékelése (1–5), **a tizedesjel pont** | valós szám |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `MusicStoreCLI`.
- Saját osztály `Album` néven, külön fájlban (`Album.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel; a `ToString()` felülírásával az album minden adatát írja ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Olvasd be a fájl tartalmát egy `List<Album>` listába! A beolvasás a `Program.cs`-ben három sor legyen: a darabolás az `Album` konstruktorában történjen. |
| 1. | Hány album szerepel a fájlban? |
| 2. | Melyik albumból adták el a legtöbb példányt? Írd ki az album minden adatát! |
| 3. | Jelent-e meg album 2015. január 1. előtt? A választ egész mondatban írd ki! |
| 4. | Keresd meg azt az **egyetlen** albumot, amelynek a címe pontosan `Csend`, és írd ki az előadóját és a kiadóját! |
| 5. | Melyik a 3 legjobbra értékelt album? Írd ki a címüket és az értékelésüket! |
| 6. | Mennyi a 2020-ban vagy azután megjelent albumok átlagos ára, egész forintra kerekítve? |
| 7. | **Kiadónként** hány album van? Darabszám szerint csökkenő sorrendben írd ki, egyenlő darabszámnál a kiadó neve szerint ábécérendben! |
| 8. | **Műfajonként** írd ki az eladott példányok összegét és az átlagos értékelést két tizedesjegyre, az eladott példányok szerint csökkenő sorrendben! |
| 9. | **Kiadónként** melyik album fogyott a legjobban? Írd ki a kiadót, az album címét és az eladott példányok számát, a kiadó neve szerint ábécérendben! |
| 10. | **Évenként** hány album jelent meg? Év szerint növekvő sorrendben írd ki! |
| 11. | Mely kiadók albumai kaptak átlagosan **legalább 4,3**-as értékelést? Írd ki a kiadót és az átlagot két tizedesjegyre, az átlag szerint csökkenő sorrendben! |
| \* | Szorgalmi: **műfajonként** írd ki a legjobb értékelést és a hozzá tartozó album címét! Ha holtverseny van, minden ilyen albumot sorolj fel. |

## Minta a kimenethez

```plaintext
1. feladat: Albumok száma: 30 db
2. feladat: A legtöbb példányban eladott album:
        Szélcsend – Papírsárkány (Ritmusgyár, Pop), 2018.11.09., 4 490 Ft, 34 800 eladott példány, értékelés: 4,2
3. feladat: Van 2015. január 1. előtt megjelent album.
4. feladat: A „Csend” előadója: Neonkert, kiadója: Kékhang Kiadó
5. feladat: A 3 legjobbra értékelt album:
        Kalotaszegi hajnal (4,9)
        Lassú víz (4,8)
        Fényév (4,8)
6. feladat: A 2020-ban vagy később megjelent albumok átlagára: 5 846 Ft
7. feladat: Kiadónként az albumok száma:
        Kékhang Kiadó: 8 db
        Dallamház: 7 db
        Polifon: 6 db
        Ritmusgyár: 6 db
        Visszhang Records: 3 db
8. feladat: Műfajonként az eladott példányok és az átlagos értékelés:
        Rock: 145 800 példány, átlag: 4,12
        Pop: 137 000 példány, átlag: 3,96
        Elektronikus: 81 500 példány, átlag: 4,37
        Népzene: 26 400 példány, átlag: 4,52
        Jazz: 17 300 példány, átlag: 4,62
9. feladat: Kiadónként a legtöbb példányban eladott album:
        Dallamház: Mélyvíz (31 200 példány)
        Kékhang Kiadó: Délibáb (25 600 példány)
        Polifon: Betonvirág (22 300 példány)
        Ritmusgyár: Szélcsend (34 800 példány)
        Visszhang Records: Visszhang (15 200 példány)
10. feladat: Évenként a megjelent albumok száma:
        2014: 1 db
        2015: 2 db
        2016: 2 db
        2017: 2 db
        2018: 2 db
        2019: 3 db
        2020: 4 db
        2021: 3 db
        2022: 3 db
        2023: 2 db
        2024: 2 db
        2025: 2 db
        2026: 2 db
11. feladat: Kiadók legalább 4,3-as átlagos értékeléssel:
        Dallamház: 4,41
        Ritmusgyár: 4,40
        Kékhang Kiadó: 4,39
Szorgalmi: Műfajonként a legjobbra értékelt album(ok):
        Elektronikus (4,8): Fényév
        Jazz (4,8): Lassú víz
        Népzene (4,9): Kalotaszegi hajnal
        Pop (4,2): Szélcsend, Csendes reggel
        Rock (4,4): Hullámtörő, Rozsda
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Az 5. feladatban a két 4,8-as album sorrendje is eltérhet.
