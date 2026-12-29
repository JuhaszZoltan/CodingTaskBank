# Programozási feladatbank

Gyakorló feladatok témánként, a könnyebbtől a nehezebb felé. Minden feladathoz tartozik leírás, ha kell, forrásfájl, és egy minta vagy ellenőrző táblázat, amellyel összevetheted a saját eredményedet. Mintamegoldás szándékosan nincs.

A feladatok neveit és adatait kitaláltuk.

## Feladatok

### C# fájlbeolvasás

Szöveges adatfájl beolvasása saját osztály példányaiba: ezzel kezdődik a legtöbb konzolos feladat.

| feladat | szint | ajánlott idő |
|---|---|---|
| [Adatfájlból osztály: négy beolvasás](csharp-file-reading/reading-data-files/README.md) | kezdő | 3 óra |

### C# LINQ

Konzolos programok, amelyek egy adatfájlból LINQ-lekérdezésekkel válaszolnak kérdésekre.

| feladat | szint | ajánlott idő |
|---|---|---|
| [Bakancs Túraklub](csharp-linq/hiking-tours/README.md) | vizsgaszint | 60 perc |
| [Tópart Hajózás](csharp-linq/balaton-cruises/README.md) | vizsgaszint | 60 perc |
| [Hangtár zeneáruház](csharp-linq/music-store/README.md) | vizsgaszint | 70 perc |
| [Falatfutár](csharp-linq/food-order/README.md) | vizsgaszint | 90 perc |
| [Városi Bringa](csharp-linq/bike-rentals/README.md) | haladó | 150 perc |

### Windows Forms

Egyablakos asztali programok vezérlőkkel és eseményekkel.

| feladat | szint | ajánlott idő |
|---|---|---|
| [Edzésnapló](winforms/workout-log/README.md) | kezdő | 45 perc |
| [Zsebpénz-napló](winforms/pocket-money/README.md) | kezdő | 60 perc |

### ASP.NET Core Web API

REST API-k kész adatbázisból, végpontokkal és ellenőrzött hibaválaszokkal.

| feladat | szint | ajánlott idő |
|---|---|---|
| [Kockavár társasjáték-kölcsönző](aspnet-api/board-game-library/README.md) | vizsgaszint | 80 perc |
| [Fenyőliget karácsonyfa-telep](aspnet-api/christmas-tree-lot/README.md) | vizsgaszint | 80 perc |

A szintek jelentése:

- **kezdő:** a témával most ismerkedőknek, sokszor tippekkel vagy részletes útmutatóval;
- **középhaladó:** a téma alapjait már ismered, és önállóan használod;
- **vizsgaszint:** becslésünk szerint akkora falat, mint a technikusi vizsga hasonló része;
- **haladó:** hosszabb vagy összetettebb annál.

Az ajánlott idő becslés, nem határidő.

## Hogyan használd?

1. Nyisd meg a feladat mappáját, olvasd végig a leírást, és ha van mellette forrásfájl, töltsd le. A fájl oldalán a **Download raw file** gomb tölti le; az egész gyűjteményt a főoldalon a **Code → Download ZIP** menüponttal kapod meg.
2. Oldd meg a feladatot önállóan.
3. Vesd össze az eredményt a mintával. Ahol eltér, ott a feltételt, a határértéket vagy a beolvasást nézd meg először.

A témák elmélete és bevezető feladatai a jegyzetekben vannak: <https://juhaszzoltan.github.io/>

## Hibát találtál?

Írd meg [itt](../../issues/new): melyik feladatban, mit vártál, és mi történt.

## Felépítés

- `<téma>/<feladat>/README.md`: a feladat leírása, mellette a forrásfájlok, az `images` mappában a képek.
- `topics.json`: a témák és a feladatok sorrendje, szintje és rövid leírása.
- `tools/check.py`: ellenőrzi, hogy minden feladat szerepel-e a listákban, és minden hivatkozott fájl megvan-e. Futtatás: `python tools/check.py`.

## Szerző és licenc

[Juhász Zoltán](https://www.linkedin.com/in/juhaszzoltan/), 2026

[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.hu)
