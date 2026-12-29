# Tehenészet

**Középhaladó feladat: amikor a fájl több sora tartozik egyetlen objektumhoz, heti összesítés és rokonsági keresés azonosító alapján.** Ajánlott idő: 75 perc.

Egy tehenészetben automata fejőgép dolgozik: a tehenek akkor mennek oda, amikor szeretnének, a gép pedig felismeri őket, és naplózza, mennyi tejet adtak. Egy hét adatait kaptad meg. Írj programot, amely összesíti a hetet, és a családi kapcsolatokat is ki tudja olvasni az azonosítókból!

## A forrásfájl

A [`milk.csv`](milk.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Azonosito;Nap;Mennyiseg_l
CAE3;4;17
CAE3;3;21
BAB1F2;6;28
```

| oszlop | jelentése | típus |
|---|---|---|
| `Azonosito` | a tehén azonosítója, angol nagybetűkből és számjegyekből | szöveg |
| `Nap` | a hét napja: 0 a hétfő, 6 a vasárnap | egész szám |
| `Mennyiseg_l` | az aznap leadott tej literben | egész szám |

- **Egy tehénnek annyi sora van, ahány napon tejet adott.** Ha egy nap kimaradt, arról nincs sor. A sorok vegyes sorrendben állnak.
- **Az azonosító elárulja az anyát:** a borjú azonosítója az anyjáé, a végén **két új karakterrel**. A `BAB1` anyja a `BA`, a `BAB1F2` anyja a `BAB1`, a nagyanyja a `BA`.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `DairyFarmCLI`.
- Saját osztály `Cow` néven, külön fájlban (`Cow.cs`). Egy példánya **egy tehén egész heti adata**: az azonosítója és egy hételemű tömb a napi mennyiségekkel. A heti összeget, a fejések számát és a napi átlagot az osztály tulajdonságai számolják ki.
- Az adatfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## A beolvasás menete

```plaintext
minden sorra a fejléc után:
    keresd meg a listában a tehenet az azonosítója alapján
    ha még nincs benne:
        hozz létre egy új tehenet, és tedd a listába
    írd be a mennyiséget a tehén tömbjébe, a nap sorszámához
```

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Cow` osztályt, és olvasd be a fájlt egy `List<Cow>` listába! Minden tehén csak **egyszer** szerepeljen benne. |
| 1. | Hány tehén adatai vannak a fájlban? |
| 2. | Hány liter tejet adtak összesen a héten? |
| 3. | Melyik tehén adta a legtöbb tejet, mennyit, és hány nap alatt? |
| 4. | **Naponta** hány liter tej jött össze, és hány tehéntől? A nap nevét írd ki, ne a sorszámát! |
| 5. | Készítsd el a `good-milkers.txt` fájlt azokról a tehenekről, amelyek **legalább három napon** adtak tejet! Soronként az azonosító és a napi átlag álljon benne, szóközzel elválasztva, az átlag egy tizedesjegyre kerekítve, csökkenő sorrendben. Az átlagba csak azok a napok számítanak, amikor volt tej. A konzolra írd ki, hány tehén került a fájlba! |
| 6. | Kérd be egy tehén azonosítóját, és írd ki, hány leszármazottja van a listában, és ebből hány a saját borja! |
| \* | Szorgalmi: írd ki azokat a teheneket, amelyeknek az **anyja is** a listában van, az azonosítójukkal és mindkettőjük heti tejmennyiségével! |

## Segítség

- **Keresés a listában:** `cows.FirstOrDefault(c => c.Id == id)`. Ha nincs ilyen, `null` az eredménye.
- A tömb elemei kezdetben nullák, így a kimaradt nap magától 0 liter.
- Átlagnál figyelj az **egész osztásra**: `(double)WeeklyTotal / MilkingDays`.
- **Leszármazott** az, akinek az azonosítója a megadottal kezdődik, de nem egyenlő vele (`StartsWith`). **Saját borjú** az, akié ezen felül pontosan két karakterrel hosszabb.
- **Az anya azonosítója** az utolsó két karakter nélkül: `id[..^2]`.

## Minta a kimenethez

```plaintext
1. feladat: Tehenek száma: 22
2. feladat: Heti tejmennyiség: 2907 liter
3. feladat: A legtöbb tejet CAB1 adta: 191 liter, 7 nap alatt
4. feladat: Tejmennyiség naponta:
	hétfő: 416 liter, 17 tehéntől
	kedd: 381 liter, 18 tehéntől
	szerda: 481 liter, 20 tehéntől
	csütörtök: 419 liter, 20 tehéntől
	péntek: 391 liter, 19 tehéntől
	szombat: 376 liter, 16 tehéntől
	vasárnap: 443 liter, 20 tehéntől
5. feladat: 20 tehén adata a good-milkers.txt fájlba írva.
6. feladat: Kérem egy tehén azonosítóját: BA
	Leszármazottai: 6, ebből a saját borja: 3
Szorgalmi: Tehenek, amelyeknek az anyja is a listában van:
	BAB1 (124 liter), anyja: BA (139 liter)
	BAB1F2 (103 liter), anyja: BAB1 (124 liter)
	BAB1F2AS (142 liter), anyja: BAB1F2 (103 liter)
	BAB1F2SC (158 liter), anyja: BAB1F2 (103 liter)
	BAB2 (161 liter), anyja: BA (139 liter)
	BAB5 (144 liter), anyja: BA (139 liter)
	CAA8 (155 liter), anyja: CA (125 liter)
	CAA8FV (110 liter), anyja: CAA8 (155 liter)
	CAB1 (191 liter), anyja: CA (125 liter)
	CAE3 (127 liter), anyja: CA (125 liter)
	DFF1 (145 liter), anyja: DF (121 liter)
	DFG2 (159 liter), anyja: DF (121 liter)
	H7C2 (125 liter), anyja: H7 (156 liter)
	H7S3 (161 liter), anyja: H7 (156 liter)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `good-milkers.txt` első két sora: `CAB1 27,3` és `BAB1F2SC 26,3`.

## Forrás

A 2024. májusi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_kozep/k_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. Az adatok kitaláltak, az eredeti forráscsomagból valók.
