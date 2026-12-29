# Videófelirat átalakítása

**Vizsgaszintű feladat: két soronként összetartozó adatok beolvasása, időszámítás, és egy valódi feliratformátum (`.srt`) előállítása.** Ajánlott idő: 90 perc.

Egy videós a Rubik-kocka kirakásáról készített oktatóvideót, és a feliratait egy egyszerű szövegfájlba gépelte. A videólejátszók viszont ezt a formát nem ismerik, nekik **SubRip** (`.srt`) kell. Írj programot, amely átalakítja a fájlt, és közben megkeresi azokat a feliratokat is, amelyeket a nézők nem tudnak végigolvasni!

## A forrásfájl

A [`captions.txt`](captions.txt) `UTF-8` kódolású. Fejléce nincs, és **két sor tartozik össze**: az első az időzítés, a második a felirat szövege. Az eleje:

```plaintext
00:02 - 00:05
Sziasztok, ez itt a Kockamester csatorna!
00:05 - 00:09
Ma megtanuljuk kirakni a háromszor hármas Rubik-kockát.
00:10 - 00:13
Nem kell hozzá semmilyen előzetes tudás.
```

- Az időzítés a felirat megjelenése és eltűnése, `perc:másodperc` alakban, mindkettő két-két számjeggyel. **A perc 59-nél nagyobb is lehet**: a `71:40` egy óra 11 perc 40 másodperc.
- A szövegben a szavakat egyetlen szóköz választja el, az elején és a végén nincs szóköz.

## A SubRip-formátum

Minden felirat négy sorból áll: sorszám 1-től, időzítés, szöveg és egy üres sor. Az időzítés `óra:perc:másodperc,ezredmásodperc` alakú, középen szóközök között `-->` nyíllal:

```plaintext
1
00:00:02,000 --> 00:00:05,000
Sziasztok, ez itt a Kockamester csatorna!

2
00:00:05,000 --> 00:00:09,000
Ma megtanuljuk kirakni a háromszor hármas Rubik-kockát.

```

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `SubtitlesCLI`.
- Saját osztály `Caption` néven, külön fájlban (`Caption.cs`). A konstruktora az időzítést és a szöveget kapja; a szavak számát, a megjelenés hosszát és a SubRip szerinti időzítést **az osztály tulajdonságai** adják meg.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. A kész `captions.srt` is ide kerüljön.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Olvasd be a fájlt egy `List<Caption>` listába! |
| 1. | Hány felirat van a fájlban? |
| 2. | Melyik felirat áll a legtöbb szóból? Írd ki a szavak számát és a szöveget! |
| 3. | Összesen mennyi ideig látható felirat a képernyőn? Percben és másodpercben írd ki! |
| 4. | Az a felirat **túl gyors**, amelyben másodpercenként több mint 2,5 szót kellene elolvasni. Írd ki az összes ilyen felirat időzítését, szavainak számát és hosszát! |
| 5. | Írd ki az utolsó felirat időzítését eredeti és SubRip-formában is! |
| 6. | Készítsd el a `captions.srt` fájlt az összes felirattal! A konzolra írd ki, hány felirat került bele. |
| \* | Szorgalmi: a videóban hosszú szünetek is vannak, amikor nincs beszéd. Két egymást követő felirat között melyik volt a leghosszabb szünet? Írd ki a hosszát másodpercben, és az utána következő feliratot! |

## Segítség

- Két sor beolvasása egy körben: a ciklusban **kétszer** hívd meg a `ReadLine()`-t, vagy a `File.ReadAllLines()` tömbjén lépkedj kettesével (`i += 2`).
- Az időket érdemes rögtön **másodpercre** átszámolni: abból minden más könnyen kijön.

| amit keresel | így kapod meg `s` másodpercből |
|---|---|
| óra | `s / 3600` |
| perc | `s / 60 % 60` |
| másodperc | `s % 60` |

- Két számjegyűre, nullával kiegészítve: `{perc:00}`.
- Az eredményt próbáld ki: tölts le vagy vegyél fel egy tetszőleges videót, tedd mellé az `.srt` fájlt ugyanazon a néven, és nyisd meg egy lejátszóban!

## Minta a kimenethez

```plaintext
1. feladat: Feliratok száma: 49
2. feladat: A legtöbb szóból álló felirat (17 szó):
	Most nézd meg az élelem másik színét, forgasd az azonos színű közép fölé, és fordítsd le kétszer!
3. feladat: A képernyőn összesen 3 perc 4 másodpercig látható felirat.
4. feladat: Túl gyors feliratok:
	03:16 - 03:21: 13 szó 5 másodperc alatt
	14:21 - 14:26: 13 szó 5 másodperc alatt
	14:27 - 14:30: 8 szó 3 másodperc alatt
	14:31 - 14:34: 8 szó 3 másodperc alatt
	27:51 - 27:56: 14 szó 5 másodperc alatt
	65:50 - 65:55: 13 szó 5 másodperc alatt
5. feladat: Az utolsó felirat időzítése:
	Eredeti: 71:40 - 71:42
	Srt: 01:11:40,000 --> 01:11:42,000
6. feladat: 49 felirat a captions.srt fájlba írva.
Szorgalmi: A leghosszabb szünet 789 másodperc, ezután jön: A negyedik lépés a sárga kereszt.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2017. májusi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_emelt/e_infoism_17maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A feliratok szövegét mi írtuk.
