# Talált tárgyak

**Kezdő REST API egyetlen kész táblával: lista, egy elem, keresés, új elem és egy állapot átállítása.** Ajánlott idő: 60 perc.

A buszokon mindennap marad valami: esernyő, fél pár kesztyű, egyszer egy furulya. Az ügyfélszolgálat eddig egy kockás füzetbe írta fel őket, és lapozgatva válaszolt a „nem találtak véletlenül egy…” kezdetű telefonokra. Az adatbázis már kész. Írj hozzá REST API-t, amelyből a pultnál futó program lekérdezheti és bővítheti a listát.

## Az adatbázis

A [`lost-property.sql`](lost-property.sql) SQL Server-szkript. Létrehozza a `LostProperty` adatbázist, benne az `Items` táblát 18 talált tárggyal. Bármikor újra lefuttathatod: visszaállítja a kiinduló adatokat.

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító, az adatbázis adja | `INT IDENTITY`, elsődleges kulcs |
| `Name` | mi az | `NVARCHAR(60)` |
| `Description` | ismertetőjel | `NVARCHAR(200)`, lehet `NULL` |
| `Line` | melyik járaton találták (`5`, `7A`) | `NVARCHAR(5)` |
| `FoundOn` | melyik napon találták | `DATE` |
| `IsReturned` | `1`: már visszakapta a gazdája | `BIT` |

## Indulás

A projekt előkészítése mindig ugyanez a hat lépés.

1. Futtasd le a szkriptet a LocalDB-n: nyisd meg a Visual Studióban (*File → Open → File*), a *Connect* gombbal válaszd a `(localdb)\MSSQLLocalDB` kiszolgálót, majd kattints az *Execute* gombra.
2. Új projekt: *ASP.NET Core Web API*, .NET 10, a *Use controllers* legyen bepipálva, a neve `LostPropertyApi`. A `WeatherForecast` nevű fájlokat törölheted.
3. NuGet-csomagok: `Microsoft.EntityFrameworkCore.SqlServer` és `Microsoft.EntityFrameworkCore.Tools`, mindkettőből a legfrissebb **10.0.x** változat.
4. A kapcsolati szöveg (connection string) az `appsettings.json`-ba:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=LostProperty;Trusted_Connection=True"
   },
   ```

5. Az entitásosztály és a `DbContext` generálása a *Package Manager Console*-ban (*Tools → NuGet Package Manager*), egyetlen sorban:

   ```powershell
   Scaffold-DbContext "Name=ConnectionStrings:DefaultConnection" Microsoft.EntityFrameworkCore.SqlServer -OutputDir Models -Context ApplicationDbContext -ContextDir Data -DataAnnotations -NoOnConfiguring
   ```

6. A `DbContext` regisztrálása a `Program.cs`-ben, a `builder.Services.AddControllers();` sor alá:

   ```csharp
   builder.Services.AddDbContext<ApplicationDbContext>(options =>
       options.UseSqlServer(
           builder.Configuration.GetConnectionString("DefaultConnection")));
   ```

A generált fájlokat ne módosítsd: egy újabb generálás felülírná a változtatásaidat.

## Követelmények

- A végpontok az `ItemsController`-ben vannak, a közös útvonaluk `/api/items`. Az azonosító az útvonalban `{id:int}`.
- Az új tárgyat fogadó végpont nem az entitást kapja, hanem egy `CreateItemDto` osztályt, ellenőrzött adatokkal és **magyar hibaüzenetekkel**. Hibás kérésre a válasz `400`, soha nem `500`.
- A projekt `.http` fájljában minden végpontra van egy jó kérés, és ahol lehet hiba, ott egy rossz is. A kérés fölött megjegyzésben áll a várt státuszkód.

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/items` | az összes tárgy, a legutóbb talált elöl; azonos napon a neve szerint | 200 | |
| `GET` | `/api/items/{id}` | egy tárgy | 200 | 404 |
| `GET` | `/api/items/search?word=…` | a még vissza nem adott tárgyak, amelyeknek a nevében **vagy** a leírásában benne van a szó; sorrend, mint a listánál | 200 | 400 |
| `POST` | `/api/items` | új tárgy; az új tárgy mindig vissza nem adott | 201 | 400 |
| `PUT` | `/api/items/{id}/returned` | a tárgyat visszaadták a gazdájának; a kérésnek nincs törzse | 204 | 404 |
| `GET` | `/api/items/lines` | **szorgalmi:** járatonként hány vissza nem adott tárgy van | 200 | |

**A `POST` törzse**

| mező | szabály | hibaüzenet |
|---|---|---|
| `name` | kötelező, legfeljebb 60 karakter | „Add meg, mi az a tárgy.” / „A megnevezés legfeljebb 60 karakter lehet.” |
| `description` | elhagyható, legfeljebb 200 karakter | „A leírás legfeljebb 200 karakter lehet.” |
| `line` | kötelező, legfeljebb 5 karakter | „Add meg, melyik járaton találták.” / „A járat jele legfeljebb 5 karakter lehet.” |
| `foundOn` | kötelező | „Add meg, melyik napon találták.” |

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd elő a projektet a hat lépéssel, és hozd létre az `ItemsController`-t! |
| 2. | Írd meg a teljes listát visszaadó végpontot, a megadott sorrenddel! |
| 3. | Írd meg az egy tárgyat visszaadó végpontot! Nem létező azonosítóra `404` a válasz. |
| 4. | Írd meg a keresést! A már visszaadott tárgyak ne jelenjenek meg benne. |
| 5. | Írd meg a `CreateItemDto` osztályt és az új tárgyat felvevő végpontot! A válasz `201`, a `Location` fejléc az új tárgy címe. |
| 6. | Írd meg a visszaadást jelző végpontot! Ha ugyanarra a tárgyra másodszor is meghívják, az nem hiba: a válasz akkor is `204`. |
| 7. | Írd meg a `.http` fájlt, és futtasd le minden kérését! |
| \* | Szorgalmi: a `/api/items/lines` végpont járatonként adja meg a vissza nem adott tárgyak számát, a legtöbb elöl; egyenlőségnél a járat jele szerint. |

## Tippek

- Az entitás itt visszaadható a válaszban: egyetlen tábla van, kapcsolat és titkos adat nélkül.
- Ha a kereső paramétere `string word` (kérdőjel nélkül), a hiányzó szóra az `[ApiController]` magától `400`-at ad. Ennek az üzenete angol marad, ez most így jó.
- A `Description` lehet `NULL`. Az adatbázisban a `NULL` egyszerűen nem találat, ezért külön vizsgálni nem kell. A fordító figyelmeztetését a `Description!` elhallgattatja.
- A `foundOn` típusa a DTO-ban `DateOnly?` legyen. Kérdőjel nélkül a hiányzó dátumból `0001-01-01` lesz, és a `[Required]` nem szól.
- A `CreatedAtAction(nameof(GetItem), new { id = item.Id }, item)` a `Location` fejlécet is kitölti.

## Minta a válaszokhoz

A `GET /api/items/1` válasza:

```json
{
  "id": 1,
  "name": "Fekete esernyő",
  "description": "Fa nyél, egy küllője törött",
  "line": "5",
  "foundOn": "2026-11-02",
  "isReturned": false
}
```

A `POST /api/items` válasza, ha a törzs csak `{ "description": "Semmi más" }` (részlet):

```json
{
  "status": 400,
  "errors": {
    "Name": [ "Add meg, mi az a tárgy." ],
    "Line": [ "Add meg, melyik járaton találták." ],
    "FoundOn": [ "Add meg, melyik napon találták." ]
  }
}
```

## Ellenőrizd

A kiinduló adatokkal, ebben a sorrendben. A mezők sorrendje és a szóközök eltérhetnek.

| Kérés | Törzs | Várt válasz |
|---|---|---|
| `GET /api/items` | | `200`, 18 tárgy; az első a Plüssnyúl, a második a Sakk-készlet, az utolsó a Fekete esernyő |
| `GET /api/items/99` | | `404` |
| `GET /api/items/abc` | | `404` |
| `GET /api/items/search?word=esernyő` | | `200`, 3 tárgy: Összecsukható esernyő, Hátizsák, Fekete esernyő |
| `GET /api/items/search?word=KESZTYŰ` | | `200`, 2 tárgy: Bőrkesztyű, Gyerekkesztyű |
| `GET /api/items/search?word=kenguru` | | `200`, üres tömb |
| `GET /api/items/search` | | `400` |
| `POST /api/items` | `{ "name": "Teknős", "description": "Plüss, sapkában", "line": "5", "foundOn": "2026-12-02" }` | `201`, az `id` 19, az `isReturned` értéke `false`; a `Location` vége `/api/items/19` |
| `POST /api/items` | `{ "name": "Bot", "line": "hatos busz", "foundOn": "2026-12-02" }` | `400`, „A járat jele legfeljebb 5 karakter lehet.” |
| `PUT /api/items/1/returned` | | `204`, másodszorra is `204` |
| `PUT /api/items/99/returned` | | `404` |
| `GET /api/items/search?word=esernyő` | | `200`, már csak 2 tárgy |
| `GET /api/items/lines` (szorgalmi) | | `200`; sorrendben: 12: 5, 5: 3, 1: 2, 2: 2, 7A: 2 |
