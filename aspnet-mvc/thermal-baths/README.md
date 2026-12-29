# Gyógyfürdők

**Alapvizsga-szintű MVC-feladat űrlappal: gyógyfürdők listája és új fürdő felvétele ellenőrzött adatokkal.** Ajánlott idő: 60 perc.

Egy idegenforgalmi iroda gyógyfürdőket gyűjt a honlapjára. A munkatársak eddig kézzel írták be az új fürdőket az adatbázisba, és sok volt az elírás. Készíts listát a meglévő fürdőkről, és egy űrlapot, amely csak értelmes adatokat fogad el!

## Az adatbázis

A [`thermal-baths.sql`](thermal-baths.sql) SQL Server-szkript. Létrehozza a `ThermalBaths` adatbázist két táblával; 6 gyógyvízfajta és 8 fürdő van benne. Bármikor újra lefuttathatod, ilyenkor az általad felvett fürdők eltűnnek.

**WaterTypes** (gyógyvízfajták)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | a gyógyvíz neve | `NVARCHAR(50)`, egyedi |
| `IsForBathing` | `1`: fürdésre való; `0`: csak ivókúrára | `BIT` |

**Baths** (fürdők)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | a fürdő neve | `NVARCHAR(80)` |
| `Town` | a település neve | `NVARCHAR(50)` |
| `WaterTypeId` | milyen gyógyvize van | `INT`, idegen kulcs: `WaterTypes.Id` |
| `Temperature` | a medence vize, Celsius-fok | `INT` |
| `TicketPrice` | a napijegy ára forintban | `INT` |

## Indulás

A projekt előkészítése mindig ugyanez a hat lépés; ha már rutinod van benne, csak a neveket nézd meg.

1. Futtasd le a szkriptet a LocalDB-n: nyisd meg a Visual Studióban (*File → Open → File*), a *Connect* gombbal válaszd a `(localdb)\MSSQLLocalDB` kiszolgálót, majd kattints az *Execute* gombra.
2. Új projekt: *ASP.NET Core Web App (Model-View-Controller)*, .NET 10, a neve `ThermalBathsWeb`.
3. NuGet-csomagok: `Microsoft.EntityFrameworkCore.SqlServer` és `Microsoft.EntityFrameworkCore.Tools`, mindkettőből a legfrissebb **10.0.x** változat.
4. A kapcsolati szöveg (connection string) az `appsettings.json`-ba:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=ThermalBaths;Trusted_Connection=True"
   },
   ```

5. Az entitásosztályok és a `DbContext` generálása a *Package Manager Console*-ban (*Tools → NuGet Package Manager*), egyetlen sorban:

   ```powershell
   Scaffold-DbContext "Name=ConnectionStrings:DefaultConnection" Microsoft.EntityFrameworkCore.SqlServer -OutputDir Models -Context ApplicationDbContext -ContextDir Data -DataAnnotations -NoOnConfiguring
   ```

6. A `DbContext` regisztrálása a `Program.cs`-ben, a `builder.Services.AddControllersWithViews();` sor alá:

   ```csharp
   builder.Services.AddDbContext<ApplicationDbContext>(options =>
       options.UseSqlServer(
           builder.Configuration.GetConnectionString("DefaultConnection")));
   ```

A generált fájlokat ne módosítsd: egy újabb generálás felülírná a változtatásaidat.

## Követelmények

- Az oldalak a `BathsController`-hez tartoznak; a controller a konstruktorában kapja meg az `ApplicationDbContext`-et.
- Az űrlap modellje **saját osztály** (például `BathForm`), nem a generált `Bath`. A szabályokat és a hibaüzeneteket attribútumokkal ezen az osztályon add meg.
- Hibás adat soha nem kerül az adatbázisba, akkor sem, ha a böngésző nem ellenőriz: a szerver mindig megnézi.
- Az oldalak a sablon közös keretét és a Bootstrapet használják; a feliratok magyarok. A felső menüben legyen „Gyógyfürdők” menüpont.

## Oldalak

| metódus | cím | mit csinál? |
|---|---|---|
| `GET` | `/Baths` | a fürdők listája név szerint ábécérendben |
| `GET` | `/Baths/Create` | üres űrlap |
| `POST` | `/Baths/Create` | ellenőrzés és mentés; siker után átirányítás a listára |

**Az űrlap mezői:**

| felirat | mező | szabály | hibaüzenet |
|---|---|---|---|
| Név | szöveg | kötelező, legfeljebb 80 karakter | „A név megadása kötelező.” / „A név legfeljebb 80 karakter lehet.” |
| Település | szöveg | kötelező, legfeljebb 50 karakter | „A település megadása kötelező.” / „A település neve legfeljebb 50 karakter lehet.” |
| Gyógyvíz | lenyíló lista | kötelező | „Válassz gyógyvizet!” |
| Vízhőfok (°C) | egész szám | kötelező, 20 és 42 között | „A vízhőfok megadása kötelező.” / „A vízhőfok 20 és 42 fok között lehet.” |
| Belépő ára (Ft) | egész szám | kötelező, 500 és 10000 között | „A belépő árának megadása kötelező.” / „A belépő ára 500 és 10000 Ft között lehet.” |

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a `/Baths` oldalt: táblázat a fürdő nevével, a településsel, a gyógyvíz **nevével**, a vízhőfokkal és a belépő árával, név szerint ábécérendben! |
| 2. | Tegyél a lista fölé egy „Új fürdő” gombot, amely az űrlapra visz! |
| 3. | Írd meg az űrlap osztályát a fenti öt mezővel, szabályaikkal és magyar hibaüzeneteikkel! |
| 4. | Készítsd el az űrlapot! A lenyíló listában csak a fürdésre való gyógyvizek szerepeljenek ábécérendben, az első sor pedig legyen „– válassz –”. |
| 5. | Hibás adatnál ugyanaz az űrlap jöjjön vissza: a hibaüzenet a mezője alatt, pirossal, a beírt értékek pedig maradjanak a mezőkben! |
| 6. | Helyes adatnál mentsd el az új fürdőt, és irányítsd át a böngészőt a listára! Ha a lista oldalát frissíted, a fürdő ne kerüljön be még egyszer. |

## Tippek

- Miért nem jó az űrlaphoz a `Bath` osztály? A `WaterType` tulajdonsága kötelező, de az űrlap csak az azonosítót küldi, ezért az ellenőrzés mindig hibát jelezne. Ráadásul a generált osztályba írt szabályok a következő generáláskor elvesznének.
- A számmezők és a választott gyógyvíz típusa `int?` legyen: így az üresen hagyott mezőre is a te üzeneted jelenik meg, a `[Required]` attribútumból.
- A lenyíló listát a hibás beküldés után is újra fel kell tölteni, különben üres lesz.

## Minta a kimenethez

![A fürdők listája: nyolc sor, fölötte az Új fürdő gomb](images/baths-list.png)

![Az üresen elküldött űrlap: öt piros hibaüzenet a mezők alatt](images/bath-form-errors.png)

A kinézet eltérhet, az adatoknak és az üzeneteknek egyezniük kell.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| megnyitod a `/Baths` oldalt | 8 fürdő; az első az Aranyhal Fürdő (Sósvölgy, konyhasós, 34 °C, 2600 Ft), az utolsó a Vadkacsa Strand és Gyógyfürdő |
| megnyitod az űrlapot, és lenyitod a listát | – válassz –, jódos-brómos, kénes, konyhasós, radonos; a keserűvíz és a savanyúvíz nincs benne |
| *Mentés* üres űrlappal | öt hibaüzenet, a mezők alatt |
| Kétszarvú Fürdő, Hévkút, gyógyvíz nélkül, 55 fok, 200 Ft | három hibaüzenet (gyógyvíz, vízhőfok, belépő); a név, a település és a két szám a mezőben maradt |
| javítod: radonos, 37 fok, 3000 Ft | a lista jelenik meg 9 fürdővel; a Kétszarvú Fürdő a negyedik |
| frissíted a lista oldalát (F5) | továbbra is 9 fürdő |

## Forrás

Az ötlet a 2024. októberi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
