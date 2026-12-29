# Lézerlövészet

**Vizsgaszintű feladat: koordinátákból távolság, távolságból pontszám, pontszámokból végeredmény, saját osztállyal és csoportosítással.** Ajánlott idő: 90 perc.

Három barát lézerfegyverrel lő egy virtuális céltáblára. Csak egy fegyverük van, ezért minden lövés előtt kockadobással döntik el, ki következik: így valaki többször is sorra kerülhet egymás után, és a lövések száma sem egyforma. Írj programot, amely a lövések koordinátáiból kiszámolja, ki nyert!

## A forrásfájl

A [`shots.txt`](shots.txt) `UTF-8` kódolású, az adatokat pontosvessző (`;`) választja el, **a tizedesjel vessző**. Fejléce nincs. Az eleje:

```plaintext
28,95;31,60
Ricsi;26,99;33,00
Pali;27,45;33,10
Pali;27,66;30,05
```

| sor | tartalma |
|---|---|
| az első | a céltábla **középpontjának** x és y koordinátája |
| a többi | egy-egy lövés, időrendben: a játékos neve, majd a találat x és y koordinátája |

## Így számold a pontot

1. A lövés **távolsága** a középponttól: √((kx − x)² + (ky − y)²), ahol (kx; ky) a középpont, (x; y) a találat.
2. A **pontszám**: 10 mínusz a távolság, **két tizedesjegyre kerekítve**.
3. Ha ez negatív, a lövés 0 pontot ér.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `LaserShootingCLI`.
- Saját osztály `Shot` néven, külön fájlban (`Shot.cs`), angol nevű tagokkal. A **konstruktora a fájl egy sorát és a lövés sorszámát kapja**.
- A távolságot és a pontszámot az osztály számolja ki.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Olvasd be a középpontot, a lövéseket pedig egy `List<Shot>` listába! A lövések sorszáma 1-től induljon. |
| 1. | Hány lövést adtak le összesen? |
| 2. | Melyik lövés volt a legpontosabb? Írd ki a sorszámát, a játékost, a koordinátákat, és három tizedesjegyre a távolságát! |
| 3. | Hány lövés ért nulla pontot? |
| 4. | Hány játékos vett részt a játékban? |
| 5. | Melyik játékos hányszor lőtt? |
| 6. | Mennyi a játékosok **átlagpontszáma**? Csökkenő sorrendben, két tizedesjegyre írd ki! |
| 7. | A játékot az nyeri, akinek a legnagyobb az átlagpontszáma. Ki nyert? |
| \* | Szorgalmi: ki lőtt a legtöbbször **egymás után**? Írd ki a sorozat hosszát, az első és az utolsó lövésének sorszámát! |

## Segítség

- A távolsághoz a középpont is kell, az viszont nem egy lövés adata. Add át a metódusnak paraméterként: `DistanceFrom(double targetX, double targetY)`.
- `double.Parse()` magyar területi beállítású gépen a vesszős számot olvassa be. Ha `FormatException`-t kapsz, a géped nem magyar beállítású: add meg a kultúrát is, `new CultureInfo("hu-HU")` alakban.
- Az első sort olvasd be külön, a ciklus a második sortól induljon.
- A négyzetgyök `Math.Sqrt()`, a kerekítés `Math.Round(érték, 2)`, a nagyobbik szám `Math.Max()`.
- A 4–7. feladathoz **egy** csoportosítás elég: tedd változóba a `GroupBy()` eredményét.

## Minta a kimenethez

```plaintext
1. feladat: Lövések száma: 65
2. feladat: A legpontosabb lövés:
	52. lövés, Ricsi, x: 29,39, y: 31,08
	Távolság a középponttól: 0,681
3. feladat: Nulla pontos lövések: 14
4. feladat: Játékosok száma: 3
5. feladat: Lövések játékosonként:
	Ricsi: 16 lövés
	Pali: 29 lövés
	Gabi: 20 lövés
6. feladat: Átlagpontszámok:
	Ricsi: 4,50 pont
	Pali: 4,28 pont
	Gabi: 3,12 pont
7. feladat: A játék nyertese: Ricsi
Szorgalmi: A leghosszabb sorozat: Pali, 5 lövés (44–48. lövés)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2018. októberi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_emelt/e_infoism_18okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A lövések adatai az eredeti forráscsomagból valók.
