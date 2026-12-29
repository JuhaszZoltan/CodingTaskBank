# Kockavár társasjáték-kölcsönző

**Vizsgaszintű REST API egyetlen táblával: kész SQL-szkriptből adatbázis, generált osztályok, végpontok, DTO-k és ellenőrzött hibaválaszok.** Ajánlott idő: 80 perc.

A **Kockavár** társasjáték-kölcsönző eddig füzetben tartotta nyilván a játékait. Most webes felületet szeretnének, amelyen a vendégek megnézhetik, mi van bent, és amelyen a pultos felveheti az új játékokat, és jelölheti, ha valamit kikölcsönöztek. Az adatbázis már elkészült: írd meg hozzá a REST API-t!

**Cél:** egy REST API elejétől a végéig, önállóan. A menete olyan, mint egy vizsgafeladaté: kész SQL-szkriptből adatbázis, abból generált osztályok, végpontok, és próbakérések, amelyek bizonyítják, hogy a kliens hibájára `400`, és nem `500` a válasz. A Visual Studio **controller-generátora** gyorsan ad egy működő controllert, de több hibával: ezeket mind neked kell kijavítanod.

## Az adatbázis

A [`board-game-library.sql`](board-game-library.sql) szkript SQL Server-szkript. Létrehozza a `BoardGameLibrary` adatbázist, benne a `BoardGames` táblát, és feltölti a kölcsönző játékaival. Bármikor újra lefuttathatod: előbb törli a meglévő adatbázist, így visszaállítja a kiinduló adatokat.

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító, az adatbázis adja | `INT IDENTITY`, elsődleges kulcs |
| `Title` | a játék címe | `NVARCHAR(80)`, kötelező |
| `Publisher` | a kiadó neve | `NVARCHAR(50)`, kötelező |
| `MinPlayers` | legalább hány fő kell hozzá | `INT` |
| `MaxPlayers` | legfeljebb hány fő játszhatja | `INT` |
| `PlayingTime` | egy játszma hossza percben | `INT` |
| `MinAge` | hány éves kortól ajánlott | `INT` |
| `IsAvailable` | `1`: bent van, kölcsönözhető; `0`: ki van kölcsönözve | `BIT` |

## Követelmények

- **.NET 10** *ASP.NET Core Web API* projekt, controllerekkel (*Use controllers*), a neve `BoardGameLibraryAPI`.
- **Database-first:** az entitásosztályt és az `ApplicationDbContext`-et a `Scaffold-DbContext` generálja. A kapcsolati szöveg (connection string) **egy helyen**, az `appsettings.json`-ban van, a `Program.cs` olvassa be; a `DbContext`-ben nincs `OnConfiguring`. A generált fájlokat kézzel nem módosítod.
- A végpontok a `BoardGamesController`-ben vannak, a közös útvonaluk `/api/boardgames`.
- Az azonosító mindenhol `int id`, az útvonalban `{id:int}`. A `CreatedAtAction` a `nameof` operátorral hivatkozik az actionre.
- A `POST` és a `PUT` nem az entitást, hanem **DTO-t** fogad, validációval és **magyar hibaüzenetekkel**. Hibás kérésre a válasz `400`, soha nem `500`.
- A projekt `.http` fájljában minden végpontra van legalább egy **jó** és egy **rossz** kérés, és a kérés fölötti megjegyzés megmondja a várt státuszkódot.

## Ezt rontja el a generátor

A controller-generátor (*API Controller with actions, using Entity Framework*) kimenete mindig ugyanaz. Ezek a hibái; a kész munkában **egyik sem maradhat benne**:

| # | amit a generátor csinál | mi a baj vele? | helyesen |
|---|---|---|---|
| 1 | egy **második kapcsolati szöveget** tesz az `appsettings.json`-ba (`"ApplicationDbContext": "…Database=ApplicationDbContext…"`) | egy nem létező adatbázisra mutat, és összezavar | töröld, csak a `DefaultConnection` maradjon |
| 2 | a listát és az egy elemet visszaadó actiont is **`GetBoardGame`**-nek nevezi | két azonos nevű action: nem egyértelmű, a `CreatedAtAction` is ezt keresi | a lista neve `GetBoardGames` |
| 3 | az útvonal `{id}` | `GET /api/boardgames/abc` → `400` és angol hiba | `{id:int}` → `404` |
| 4 | a `PUT` és a `DELETE` paramétere `int? id` | az `id` nem lehet hiányzó, és nem következetes | `int id` |
| 5 | `CreatedAtAction("GetBoardGame", …)` szöveggel | elírásnál csak futáskor derül ki | `CreatedAtAction(nameof(GetBoardGame), …)` |
| 6 | a lista `ToListAsync()` rendezés nélkül | a feladat cím szerinti sorrendet kér | `OrderBy(g => g.Title)` |
| 7 | a `POST` és a `PUT` az **entitást** (`BoardGame`) fogadja | `id`-val küldött `POST` → **`500`**; rossz számok → `201`, beírja őket; angol hibaüzenetek | `CreateBoardGameDTO`, `UpdateBoardGameDTO` |
| 8 | a `PUT` az `id`-t a törzsben is várja (`if (id != boardgame.Id) return BadRequest();`), `try`–`catch`, `BoardGameExists` | `id` nélküli törzzsel **minden** `PUT` `400`, nem létező játékra is `400` a `404` helyett | `FindAsync`, `404`, mezőnként átírás |
| 9 | nincs `namespace`, a kommentekben `api/BoardGame` áll | a többi fájlod fájlszintű `namespace`-t használ; a komment hazudik | `namespace BoardGameLibraryAPI.Controllers;`, `// GET: api/boardgames` |

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/boardgames` | az összes játék, cím szerint ábécérendben | 200 | |
| `GET` | `/api/boardgames/{id}` | egy játék | 200 | 404 |
| `POST` | `/api/boardgames` | új játék; az új játék mindig kölcsönözhető | 201 | 400 |
| `PUT` | `/api/boardgames/{id}` | a játék összes adatának cseréje, a kölcsönözhetőséggel együtt | 204 | 400, 404 |
| `DELETE` | `/api/boardgames/{id}` | a játék törlése | 204 | 404 |
| `GET` | `/api/boardgames/players/{count}` | **szorgalmi:** a kölcsönözhető játékok, amelyekkel `count` fő játszhat | 200 | |

**Érvényes adatok** (a `POST` és a `PUT` törzsében):

| mező | szabály | hibaüzenet |
|---|---|---|
| `title` | kötelező, legfeljebb 80 karakter | „A cím megadása kötelező.” / „A cím legfeljebb 80 karakter lehet.” |
| `publisher` | kötelező, legfeljebb 50 karakter | „A kiadó megadása kötelező.” / „A kiadó neve legfeljebb 50 karakter lehet.” |
| `minPlayers` | 1 és 10 között | „A játékosok legkisebb száma 1 és 10 között lehet.” |
| `maxPlayers` | 1 és 20 között | „A játékosok legnagyobb száma 1 és 20 között lehet.” |
| `playingTime` | 5 és 300 között | „A játékidő 5 és 300 perc között lehet.” |
| `minAge` | 3 és 18 között | „A korhatár 3 és 18 év között lehet.” |
| `isAvailable` | csak a `PUT`-ban; a `POST`-ban nincs ilyen mező | |

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre az adatbázist a szkriptből a LocalDB-n, és nézd meg, hány játék van a táblában! |
| 2. | Hozd létre a projektet, és töltsd fel **rögtön** egy GitHub-repóba! |
| 3. | Telepítsd az EF Core csomagjait, add meg a kapcsolati szöveget, generáld le az osztályokat a `Scaffold-DbContext` paranccsal, és regisztráld a `DbContext`-et a `Program.cs`-ben! |
| 4. | Készítsd el a `BoardGamesController`-t a két `GET` és a `DELETE` végponttal! A lista cím szerint rendezett legyen. |
| 5. | Készítsd el a `POST` végpontot egy `CreateBoardGameDTO` osztállyal, a fenti validációval! |
| 6. | Készítsd el a `PUT` végpontot egy `UpdateBoardGameDTO` osztállyal! Az `id` csak az URL-ben szerepeljen. |
| 7. | Írd meg a `.http` fájlt: minden végpontra egy jó és egy rossz kérés, megjegyzésben a várt státuszkóddal! |
| \* | Szorgalmi: a `GET /api/boardgames/players/{count}` végpont a **kölcsönözhető** játékok közül azokat adja vissza, amelyeket `count` fő játszhat (`MinPlayers <= count <= MaxPlayers`), a játékidő szerint növekvő sorrendben, egyenlő játékidőnél cím szerint. |

## Minta a válaszokhoz

A kiinduló, 24 játékot tartalmazó adatbázison. A portszám nálad más lesz.

```text
GET /api/boardgames                        → 200 OK, 24 játék:
                                             Árnyékvadász, Bagolyposta, Bányászok, … , Vándorcirkusz, Vasútépítők

GET /api/boardgames/7                      → 200 OK
{
  "id": 7,
  "title": "Ősök öröksége",
  "publisher": "Ködös Domb Kiadó",
  "minPlayers": 2,
  "maxPlayers": 4,
  "playingTime": 120,
  "minAge": 14,
  "isAvailable": true
}

GET /api/boardgames/9999                   → 404 Not Found
GET /api/boardgames/abc                    → 404 Not Found

POST /api/boardgames                       → 201 Created
{                                            Location: http://localhost:5146/api/BoardGames/25
  "title": "Erdei kalandtúra",               {
  "publisher": "Kockavár Kiadó",               "id": 25,
  "minPlayers": 2,                             "title": "Erdei kalandtúra",
  "maxPlayers": 6,                             …
  "playingTime": 35,                           "isAvailable": true
  "minAge": 7                                }
}

POST /api/boardgames, "minPlayers": 0,     → 400 Bad Request
"playingTime": 400, "minAge": 2              "errors": {
                                               "MinAge": [ "A korhatár 3 és 18 év között lehet." ],
                                               "MinPlayers": [ "A játékosok legkisebb száma 1 és 10 között lehet." ],
                                               "PlayingTime": [ "A játékidő 5 és 300 perc között lehet." ]
                                             }

PUT /api/boardgames/25, "isAvailable": false → 204 No Content
PUT /api/boardgames/9999                   → 404 Not Found
DELETE /api/boardgames/25                  → 204 No Content, másodszorra 404 Not Found

GET /api/boardgames/players/2 (szorgalmi)  → 200 OK, 15 játék:
                                             Bagolyposta (15 perc), Árnyékvadász (20), Mézeskalács-verseny (25),
                                             Kalandor kártyák (30), Lámpásünnep (30), Piactér (30), Rejtvényvár (30), …
                                             az utolsó: Ősök öröksége (120)
```

A válaszok formája (szóközök, sorrend a JSON-on belül) eltérhet, a státuszkódoknak és az adatoknak viszont egyezniük kell.
