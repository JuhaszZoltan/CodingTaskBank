# Fenyőliget karácsonyfa-telep

**Vizsgaszintű REST API, középpontban a Visual Studio controller-generátorával: a generált kód hibáinak felismerése és kijavítása.** Ajánlott idő: 80 perc.

A **Fenyőliget** karácsonyfa-telepen decemberben percenként kérdezik: „Van még két méter körüli Nordmann tízezer alatt?” A pultos eddig a telep végébe sétált, hogy megnézze. Az adatbázis már kész: írd meg hozzá a REST API-t, hogy a pultnál egy kattintással kiderüljön, mi kapható még.

**Cél:** egy REST API kész adatbázisból, a [Kockavár](../board-game-library/README.md) menetével. A hangsúly most azon van, amit a Visual Studio **controller-generátora** elront. A generált kód lefordul és „működik”, csak éppen rossz kérésre `500`-at ad, nincs rendezés, nincs magyar hibaüzenet, és két azonos nevű action van benne. A vizsgán ezt mind neked kell kijavítanod.

## Az adatbázis

A [`christmas-tree-lot.sql`](christmas-tree-lot.sql) szkript SQL Server-szkript. Létrehozza a `ChristmasTreeLot` adatbázist, benne a `Trees` táblát, és feltölti a telep fáival. Bármikor újra lefuttathatod: előbb törli a meglévő adatbázist, így visszaállítja a kiinduló adatokat.

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító, az adatbázis adja | `INT IDENTITY`, elsődleges kulcs |
| `Species` | a fenyő fajtája | `NVARCHAR(40)`, kötelező |
| `Grower` | a termelő (faiskola, kertészet) neve | `NVARCHAR(50)`, kötelező |
| `HeightCm` | magasság centiméterben | `INT` |
| `Price` | ár forintban | `INT` |
| `IsPotted` | `1`: cserepes (visszaültethető); `0`: vágott | `BIT` |
| `IsSold` | `1`: már eladták; `0`: még kapható | `BIT` |

## Követelmények

- **.NET 10** *ASP.NET Core Web API* projekt, controllerekkel (*Use controllers*), a neve `ChristmasTreeLotAPI`.
- **Database-first:** az entitásosztályt és az `ApplicationDbContext`-et a `Scaffold-DbContext` generálja. A kapcsolati szöveg (connection string) **egy helyen**, az `appsettings.json`-ban van, a `Program.cs` olvassa be; a `DbContext`-ben nincs `OnConfiguring`. A generált fájlokat kézzel nem módosítod.
- A végpontok a `TreesController`-ben vannak, a közös útvonaluk `/api/trees`.
- Az azonosító mindenhol `int id`, az útvonalban `{id:int}`. Minden action neve egyértelmű, a `CreatedAtAction` a `nameof` operátorral hivatkozik.
- A `POST` és a `PUT` nem az entitást, hanem **DTO-t** fogad, validációval és **magyar hibaüzenetekkel**. Hibás kérésre a válasz `400`, soha nem `500`.
- A projekt `.http` fájljában minden végpontra van legalább egy **jó** és egy **rossz** kérés, és a kérés fölötti megjegyzés megmondja a várt státuszkódot. **Le is futtatod őket.**

## Ezt rontja el a generátor

A controller-generátor (*API Controller with actions, using Entity Framework*) kimenete mindig ugyanaz. Ezek a hibái; a kész munkában **egyik sem maradhat benne**:

| # | amit a generátor csinál | mi a baj vele? | helyesen |
|---|---|---|---|
| 1 | egy **második kapcsolati szöveget** tesz az `appsettings.json`-ba (`"ApplicationDbContext": "…Database=ApplicationDbContext…"`) | egy nem létező adatbázisra mutat, és összezavar | töröld, csak a `DefaultConnection` maradjon |
| 2 | a listát és az egy elemet visszaadó actiont is **`GetTree`**-nek nevezi | két azonos nevű action: nem egyértelmű, a `CreatedAtAction` is ezt keresi | a lista neve `GetTrees` |
| 3 | az útvonal `{id}` | `GET /api/trees/abc` → `400` és angol hiba | `{id:int}` → `404` |
| 4 | a `PUT` és a `DELETE` paramétere `int? id` | az `id` nem lehet hiányzó, és nem következetes | `int id` |
| 5 | `CreatedAtAction("GetTree", …)` szöveggel | elírásnál csak futáskor derül ki | `CreatedAtAction(nameof(GetTree), …)` |
| 6 | a lista `ToListAsync()` rendezés nélkül | a feladat ár szerinti sorrendet kér | `OrderBy(t => t.Price)` |
| 7 | a `POST` és a `PUT` az **entitást** (`Tree`) fogadja | `id`-val küldött `POST` → **`500`**; rossz számok → `201`, beírja őket; angol hibaüzenetek | `CreateTreeDTO`, `UpdateTreeDTO` |
| 8 | a `PUT` az `id`-t a törzsben is várja (`if (id != tree.Id) return BadRequest();`), `try`–`catch`, `TreeExists` | `id` nélküli törzzsel **minden** `PUT` `400`, nem létező fára is `400` a `404` helyett | `FindAsync`, `404`, mezőnként átírás |
| 9 | nincs `namespace`, a kommentekben `api/Tree` áll | a többi fájlod fájlszintű `namespace`-t használ; a komment hazudik | `namespace ChristmasTreeLotAPI.Controllers;`, `// GET: api/trees` |

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/trees` | az összes fa, **ár szerint növekvő** sorrendben | 200 | |
| `GET` | `/api/trees/{id}` | egy fa | 200 | 404 |
| `POST` | `/api/trees` | új fa; az új fa mindig kapható (nincs eladva) | 201 | 400 |
| `PUT` | `/api/trees/{id}` | a fa összes adatának cseréje, az eladottsággal együtt | 204 | 400, 404 |
| `DELETE` | `/api/trees/{id}` | a fa törlése | 204 | 404 |
| `GET` | `/api/trees/budget/{maxPrice}` | **szorgalmi:** a még kapható fák, amelyek ára legfeljebb `maxPrice` | 200 | |

**Érvényes adatok** (a `POST` és a `PUT` törzsében):

| mező | szabály | hibaüzenet |
|---|---|---|
| `species` | kötelező, legfeljebb 40 karakter | „A fajta megadása kötelező.” / „A fajta legfeljebb 40 karakter lehet.” |
| `grower` | kötelező, legfeljebb 50 karakter | „A termelő megadása kötelező.” / „A termelő neve legfeljebb 50 karakter lehet.” |
| `heightCm` | 50 és 400 között | „A magasság 50 és 400 cm között lehet.” |
| `price` | 1000 és 200000 között | „Az ár 1000 és 200000 Ft között lehet.” |
| `isPotted` | igaz vagy hamis | |
| `isSold` | csak a `PUT`-ban; a `POST`-ban nincs ilyen mező | |

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre az adatbázist a szkriptből a LocalDB-n, és nézd meg, hány fa van a táblában! |
| 2. | Hozd létre a projektet, és töltsd fel **rögtön** egy GitHub-repóba! |
| 3. | Telepítsd az EF Core csomagjait, add meg a kapcsolati szöveget, generáld le az osztályokat a `Scaffold-DbContext` paranccsal, és regisztráld a `DbContext`-et a `Program.cs`-ben! |
| 4. | Generáld le a `TreesController`-t, és **javítsd ki a generátor 1–6. és 9. hibáját** (fenti táblázat): két `GET` és a `DELETE` végpont, ár szerint rendezett lista! |
| 5. | Írd át a `POST` végpontot úgy, hogy egy `CreateTreeDTO` osztályt fogadjon, a fenti validációval! |
| 6. | Írd át a `PUT` végpontot úgy, hogy egy `UpdateTreeDTO` osztályt fogadjon! Az `id` csak az URL-ben szerepeljen, nem létező fára `404` legyen a válasz. |
| 7. | Írd meg és **futtasd le** a `.http` fájlt: minden végpontra egy jó és egy rossz kérés, megjegyzésben a várt státuszkóddal! |
| \* | Szorgalmi: a `GET /api/trees/budget/{maxPrice}` végpont a **még kapható** fák közül azokat adja vissza, amelyek ára legfeljebb `maxPrice` (`Price <= maxPrice`), magasság szerint **csökkenő** sorrendben, egyforma magasságnál ár szerint növekvőben. |

## Minta a válaszokhoz

A kiinduló, 24 fát tartalmazó adatbázison. A portszám nálad más lesz.

```text
GET /api/trees                             → 200 OK, 24 fa, ár szerint növekvő sorrendben:
                                             Lucfenyő (3900 Ft), Omorika-fenyő (4500), Erdeifenyő (5500), …
                                             az utolsó: Ezüstfenyő (49900)

GET /api/trees/7                           → 200 OK
{
  "id": 7,
  "species": "Erdeifenyő",
  "grower": "Börzsönyi Zöldág Bt.",
  "heightCm": 160,
  "price": 7500,
  "isPotted": false,
  "isSold": false
}

GET /api/trees/9999                        → 404 Not Found
GET /api/trees/abc                         → 404 Not Found

POST /api/trees                            → 201 Created
{                                            Location: http://localhost:5180/api/Trees/25
  "species": "Nordmann-fenyő",               {
  "grower": "Fenyőliget Kertészet",            "id": 25,
  "heightCm": 170,                             "species": "Nordmann-fenyő",
  "price": 15900,                              …
  "isPotted": false                            "isSold": false
}                                            }

POST /api/trees, "heightCm": 30,           → 400 Bad Request
"price": 500                                 "errors": {
                                               "Price": [ "Az ár 1000 és 200000 Ft között lehet." ],
                                               "HeightCm": [ "A magasság 50 és 400 cm között lehet." ]
                                             }

PUT /api/trees/25, "isSold": true          → 204 No Content
PUT /api/trees/9999                        → 404 Not Found
DELETE /api/trees/25                       → 204 No Content, másodszorra 404 Not Found

GET /api/trees/budget/10000 (szorgalmi)    → 200 OK, 13 fa:
                                             Lucfenyő (250 cm, 9500 Ft), Lucfenyő (200 cm, 8800),
                                             Erdeifenyő (180 cm, 9200), Ezüstfenyő (180 cm, 10000), …
                                             az utolsó: Omorika-fenyő (60 cm, 4500)
```

A válaszok formája (szóközök, sorrend a JSON-on belül) eltérhet, a státuszkódoknak és az adatoknak viszont egyezniük kell.
