# Mérőóra-napló

**Középhaladó REST API két kapcsolt táblával: beágyazott adatok, fogyasztás számolása és két szabály, amelyet minden új leolvasásnak be kell tartania.** Ajánlott idő: 75 perc.

Egy család minden hónap elején felírja a hűtőre a villany-, a gáz- és a vízóra állását. A papír idén kétszer tűnt el, egyszer pedig valaki elírta a gázt, és három hónapig senki sem értette a számlát. Az adatbázis már kész. Írj hozzá REST API-t, amely tárolja a leolvasásokat, kiszámolja a fogyasztást, és a nyilvánvaló elírást nem engedi be.

## Az adatbázis

A [`meter-log.sql`](meter-log.sql) SQL Server-szkript. Létrehozza a `MeterLog` adatbázist két táblával; 5 óra és 16 leolvasás van benne. Bármikor újra lefuttathatod: visszaállítja a kiinduló adatokat.

**Meters** (órák)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | az óra neve | `NVARCHAR(40)`, egyedi |
| `Unit` | mértékegység: `kWh` vagy `m³` | `NVARCHAR(5)` |

**Readings** (leolvasások)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `MeterId` | melyik óráé | `INT`, idegen kulcs: `Meters.Id` |
| `ReadOn` | melyik napon olvasták le | `DATE`; egy órához naponta egy |
| `Value` | az óra állása | `INT` |

Két dologra figyelj az adatokban: a *Kerti csap* órájához még nincs leolvasás, a *Vízóra* sorait pedig nem időrendben írták be. Az „utolsó leolvasás” ezért a legkésőbbi **napot** jelenti, nem a legnagyobb `Id`-t.

## Indulás

A projekt előkészítése mindig ugyanez a hat lépés; ha már rutinod van benne, csak a neveket nézd meg.

1. Futtasd le a szkriptet a LocalDB-n: nyisd meg a Visual Studióban (*File → Open → File*), a *Connect* gombbal válaszd a `(localdb)\MSSQLLocalDB` kiszolgálót, majd kattints az *Execute* gombra.
2. Új projekt: *ASP.NET Core Web API*, .NET 10, a *Use controllers* legyen bepipálva, a neve `MeterLogApi`.
3. NuGet-csomagok: `Microsoft.EntityFrameworkCore.SqlServer` és `Microsoft.EntityFrameworkCore.Tools`, mindkettőből a legfrissebb **10.0.x** változat.
4. A kapcsolati szöveg (connection string) az `appsettings.json`-ba:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=MeterLog;Trusted_Connection=True"
   },
   ```

5. Az entitásosztályok és a `DbContext` generálása a *Package Manager Console*-ban (*Tools → NuGet Package Manager*), egyetlen sorban:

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

- A végpontok a `MetersController`-ben vannak, a közös útvonaluk `/api/meters`. Az azonosító az útvonalban `{id:int}`.
- A válaszok és a kérések is **DTO-k**, entitás nem megy ki és nem jön be.
- A hibaüzenetek magyarok. Hibás kérésre a válasz `400`, a meglévő adatoknak ellentmondó leolvasásra `409`, soha nem `500`.
- A projekt `.http` fájljában minden végpontra van egy jó és egy rossz kérés, fölötte megjegyzésben a várt státuszkóddal.

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/meters` | az órák név szerint, mindegyik az utolsó leolvasásának napjával és értékével | 200 | |
| `GET` | `/api/meters/{id}` | egy óra az összes leolvasásával, időrendben | 200 | 404 |
| `GET` | `/api/meters/{id}/consumption` | a fogyasztás két egymást követő leolvasás között, időrendben | 200 | 404 |
| `POST` | `/api/meters/{id}/readings` | új leolvasás; a `Location` az óra címe | 201 | 400, 404, 409 |
| `DELETE` | `/api/meters/{id}/readings/last` | az óra utolsó leolvasásának törlése, ha elírták | 204 | 404 |

**A `POST` törzse**

| mező | szabály | hibaüzenet |
|---|---|---|
| `readOn` | kötelező | „Add meg a leolvasás napját.” |
| `value` | kötelező, 0 és 999999 között | „Add meg az óra állását.” / „Az óra állása 0 és 999999 között lehet.” |

**Mikor `409` a válasz?** Ebben a sorrendben ellenőrizd; az üzenet a válasz `detail` mezőjébe kerül:

| szabály | üzenet |
|---|---|
| az új leolvasás napja későbbi, mint az óra utolsó leolvasásáé | „Az új leolvasás napja csak 2026-12-01 után lehet.” (az utolsó nap az adatbázisból) |
| az állás nem kisebb az utolsónál; egyenlő lehet | „Az óra nem járhat visszafelé: az utolsó állás 19353 kWh.” (az érték és a mértékegység az adatbázisból) |

Az óra első leolvasására egyik szabály sem vonatkozik.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd elő a projektet a hat lépéssel, és hozd létre a `MetersController`-t! |
| 2. | Írd meg az órák listáját! A leolvasás nélküli óránál a `lastReadOn` és a `lastValue` értéke `null`. |
| 3. | Írd meg az egy órát visszaadó végpontot, benne a leolvasások tömbjével! |
| 4. | Írd meg az új leolvasást fogadó végpontot, egyelőre csak a kötelező mezők és a tartomány ellenőrzésével! |
| 5. | Egészítsd ki a két `409`-es szabállyal! |
| 6. | Írd meg az utolsó leolvasás törlését! Ha az óra nem létezik, vagy nincs leolvasása, `404` a válasz. |
| 7. | Írd meg a fogyasztást! Az `amount` a két állás különbsége, a `perDay` az egy napra jutó átlag, egy tizedesjegyre kerekítve. Egyetlen leolvasásból nem lesz fogyasztás: a válasz üres tömb. |
| 8. | Írd meg a `.http` fájlt, és futtasd le minden kérését! |

## Tippek

- Ha az entitást adnád vissza a leolvasásaival együtt, a JSON körbeérne: az órának vannak leolvasásai, azoknak órája, annak leolvasásai. A DTO-ra vetítés (`Select`) ezt is megoldja.
- A bejövő DTO-ban a `readOn` típusa `DateOnly?`, a `value` típusa `int?` legyen. Kérdőjel nélkül a hiányzó állásból `0` lesz, és a `[Required]` nem szól.
- Üres halmazon a `Max` nem tud értéket adni. Ha nullázható típust kérsz tőle, `null` lesz belőle: `m.Readings.Max(r => (DateOnly?)r.ReadOn)`.
- A `409` a `Problem` metódussal készül: `return Problem(detail: "…", statusCode: StatusCodes.Status409Conflict);`
- Két dátum között eltelt napok: `to.ReadOn.DayNumber - from.ReadOn.DayNumber`.
- Két egész szám hányadosa C#-ban egész. A napi átlaghoz az egyiket alakítsd `double` típusúvá.
- A fogyasztást nem kell egyetlen lekérdezéssel megoldani. Kérd le a leolvasásokat rendezve, és menj végig rajtuk egy ciklussal.

## Minta a válaszokhoz

A `GET /api/meters` válaszának első két eleme:

```json
[
  { "id": 2, "name": "Gázóra", "unit": "m³", "lastReadOn": "2026-12-01", "lastValue": 7603 },
  { "id": 4, "name": "Kerti csap", "unit": "m³", "lastReadOn": null, "lastValue": null }
]
```

A `GET /api/meters/3` válasza:

```json
{
  "id": 3,
  "name": "Vízóra",
  "unit": "m³",
  "readings": [
    { "id": 13, "readOn": "2026-07-01", "value": 861 },
    { "id": 14, "readOn": "2026-08-01", "value": 878 },
    { "id": 12, "readOn": "2026-10-01", "value": 902 },
    { "id": 15, "readOn": "2026-12-01", "value": 921 }
  ]
}
```

A `GET /api/meters/3/consumption` válasza:

```json
[
  { "from": "2026-07-01", "to": "2026-08-01", "amount": 17, "perDay": 0.5 },
  { "from": "2026-08-01", "to": "2026-10-01", "amount": 24, "perDay": 0.4 },
  { "from": "2026-10-01", "to": "2026-12-01", "amount": 19, "perDay": 0.3 }
]
```

## Ellenőrizd

A kiinduló adatokkal, ebben a sorrendben. A mezők sorrendje és a szóközök eltérhetnek.

| Kérés | Törzs | Várt válasz |
|---|---|---|
| `GET /api/meters` | | `200`, 5 óra: Gázóra, Kerti csap, Napelem, Villanyóra, Vízóra; a Vízóra utolsó állása 921 |
| `GET /api/meters/3` | | `200`, 4 leolvasás: 861, 878, 902, 921 |
| `GET /api/meters/4` | | `200`, a `readings` üres tömb |
| `GET /api/meters/99` | | `404` |
| `GET /api/meters/2/consumption` | | `200`, 4 elem; az `amount` 14, 12, 96, 166, a `perDay` 0.2, 0.4, 3, 5.7 |
| `GET /api/meters/5/consumption` | | `200`, üres tömb |
| `GET /api/meters/99/consumption` | | `404` |
| `POST /api/meters/1/readings` | `{ "readOn": "2027-01-02", "value": 19688 }` | `201`, a `Location` vége `/api/meters/1` |
| `POST /api/meters/1/readings` | `{ "readOn": "2027-01-02", "value": 19700 }` | `409`, „Az új leolvasás napja csak 2027-01-02 után lehet.” |
| `POST /api/meters/1/readings` | `{ "readOn": "2027-02-01", "value": 9999 }` | `409`, „Az óra nem járhat visszafelé: az utolsó állás 19688 kWh.” |
| `POST /api/meters/1/readings` | `{ }` | `400`, mindkét mezőhöz tartozik üzenet |
| `POST /api/meters/1/readings` | `{ "readOn": "2027-02-01", "value": -5 }` | `400`, „Az óra állása 0 és 999999 között lehet.” |
| `POST /api/meters/99/readings` | `{ "readOn": "2027-02-01", "value": 5 }` | `404` |
| `POST /api/meters/4/readings` | `{ "readOn": "2026-12-05", "value": 0 }` | `201`, az első leolvasás |
| `DELETE /api/meters/1/readings/last` | | `204`; a Villanyóra utolsó állása újra 19353 |
| `DELETE /api/meters/4/readings/last` | | `204`, másodszorra `404` |
