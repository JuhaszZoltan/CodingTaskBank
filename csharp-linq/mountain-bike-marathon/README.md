# Hegyikerékpár-maraton

**Középhaladó feladat: egy verseny eredménylistája, versenyidő mint időtartam, rejtett adat a rajtszámban, csoportosítások LINQ-kal.** Ajánlott idő: 75 perc.

A Vadkörte Hegyikerékpár-maratonon négy távon indulhattak a versenyzők, egészen a 18 kilométeres bemutatkozó körtől a 92 kilométeres hosszú távig. **221-en álltak rajthoz**, a célba érkezők listáját kaptad meg. Írj programot, amely elkészíti a verseny összesítőjét!

## A forrásfájlok

A [`marathon.csv`](marathon.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású, az első sora fejléc. Az eleje:

```csv
Rajtszam;Kategoria;Nev;Egyesulet;Ido
K57;m3f;Balla Ábel;Kavicsugratók KSE;3:43:30
K80;m1f;Balla Csongor;;3:08:01
M177;u15f;Balla Lóránt;Völgyhíd Bringások;1:00:54
```

| oszlop | jelentése | típus |
|---|---|---|
| `Rajtszam` | a rajtszám; **az első betűje a távot jelöli** | szöveg |
| `Kategoria` | korosztály és nem, például `m1f` | szöveg |
| `Nev` | a versenyző neve | szöveg |
| `Egyesulet` | az egyesülete; **üres**, ha egyéni induló | szöveg |
| `Ido` | a versenyideje, `óra:perc:másodperc` | időtartam |

A kategória utolsó betűje `f` (férfi) vagy `n` (nő), előtte a korosztály áll: `u15`, `u17` és `u19` az utánpótlás, `e` a felnőtt, `m1`, `m2` és `m3` a három szenior korosztály.

A [`RaceDistance.cs`](RaceDistance.cs) egy kész osztály: a konstruktora a rajtszámot kapja, a `Kilometres` tulajdonsága megadja a táv hosszát.

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `BikeMarathonCLI`.
- Saját osztály `Result` néven, külön fájlban (`Result.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**. Az idő `TimeSpan` típusú legyen, a táv hosszát a kész osztály számolja ki. A `ToString()` felülírásával (`override`) írja ki a versenyzőt.
- A `RaceDistance.cs` fájlt vedd fel a projektbe, módosítani nem kell.
- Az adatfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Result` osztályt, és olvasd be a fájlt egy `List<Result>` listába! |
| 1. | Hányan értek célba, és a 221 induló hány százaléka **nem**? Egy tizedesjegyre írd ki! |
| 2. | Hány **nő** ért célba a 36 kilométeres távon? |
| 3. | Volt-e olyan versenyző, aki **hat óránál tovább** volt a pályán? Egész mondatban írd ki! |
| 4. | Ki nyerte a 36 kilométeres távot a **felnőtt férfiak** között (`ef`)? Írd ki a rajtszámát, a nevét, az egyesületét, az idejét és az átlagsebességét! |
| 5. | **Távonként** hányan értek célba, és mennyi az átlagos idejük? Az átlagot kerekítsd egész másodpercre! |
| 6. | A **férfiak** közül kategóriánként hányan értek célba? Létszám szerint csökkenő sorrendben írd ki! |
| 7. | Melyik három **egyesület** versenyzői teljesítették összesen a legtöbb kilométert? Az egyéni indulókat hagyd ki! |
| \* | Szorgalmi: ki volt a leggyorsabb az egyes távokon, nemtől és kortól függetlenül? Írd ki mindegyikük adatait az átlagsebességgel együtt! |

## Segítség

- `TimeSpan.Parse("3:43:30")` érti ezt az alakot. Két időtartam összehasonlítható: `r.Time > TimeSpan.FromHours(6)`.
- **Átlagsebesség:** kilométer osztva órával. Az időtartam órában, törtként: `Time.TotalHours`. A `Time.Hours` csak az egész órákat adja.
- **Időtartamok átlaga:** az `Average()` nem tud `TimeSpan`-t átlagolni. Átlagold a másodperceket (`TotalSeconds`), majd alakítsd vissza: `TimeSpan.FromSeconds(…)`.
- `TimeSpan` kiírása: `{Time:h\\:mm\\:ss}`.

## Minta a kimenethez

```plaintext
1. feladat: Célba ért: 206, nem ért célba: 6,8%
2. feladat: Nők a 36 km-es távon: 22
3. feladat: Volt olyan versenyző, aki hat óránál tovább volt a pályán.
4. feladat: A 36 km-es táv győztese a felnőtt férfiaknál:
	R37 Harmat Zalán (egyesület nélkül), 1:42:39, átlagosan 21,0 km/h
5. feladat: Távonként:
	18 km: 30 célba érkező, átlagos idő: 1:05:52
	36 km: 90 célba érkező, átlagos idő: 2:10:11
	58 km: 62 célba érkező, átlagos idő: 3:47:15
	92 km: 24 célba érkező, átlagos idő: 6:17:54
6. feladat: A férfiak kategóriánként:
	ef: 41 fő
	m1f: 38 fő
	m2f: 37 fő
	m3f: 19 fő
	u19f: 14 fő
	u17f: 6 fő
	u15f: 2 fő
7. feladat: A három legtöbbet teljesítő egyesület:
	Váltóállítók TK: 17 versenyző, összesen 814 km
	Hegyi Fék SE: 16 versenyző, összesen 752 km
	Küllő és Társai: 15 versenyző, összesen 732 km
Szorgalmi: A leggyorsabb versenyző távonként:
	18 km: M110 Dallos Ferenc (egyesület nélkül), 0:41:49, átlagosan 25,8 km/h
	36 km: R166 Ináncsi Ferenc (egyesület nélkül), 1:35:32, átlagosan 22,6 km/h
	58 km: K22 Kardos Rajmund (egyesület nélkül), 2:44:35, átlagosan 21,1 km/h
	92 km: H80 Balla Piroska (egyesület nélkül), 4:39:41, átlagosan 19,7 km/h
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2022. októberi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_kozep/k_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. A verseny és az eredménylista kitalált.
