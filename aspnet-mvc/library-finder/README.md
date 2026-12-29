# Könyvtárkereső

**Alapvizsga-szintű MVC-feladat két kapcsolt táblával: települések, könyvtáraik és egy kereső.** Ajánlott idő: 60 perc.

Egy kistérség hat településének közös weboldala lesz, amelyen a lakók megkereshetik a legközelebbi könyvtárat. Az adatbázis már kész. Három oldal kell: a települések listája, egy település könyvtárai, és az összes könyvtár keresővel.

## Az adatbázis

A [`library-finder.sql`](library-finder.sql) SQL Server-szkript. Létrehozza a `LibraryFinder` adatbázist két táblával; 6 település és 14 könyvtár van benne. Bármikor újra lefuttathatod.

**Towns** (települések)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | a település neve | `NVARCHAR(50)`, egyedi |

**Libraries** (könyvtárak)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | a könyvtár neve | `NVARCHAR(100)` |
| `TownId` | melyik településen van | `INT`, idegen kulcs: `Towns.Id` |
| `Address` | utca és házszám | `NVARCHAR(100)` |
| `IsOpenOnSaturday` | `1`: szombaton is nyitva van | `BIT` |

## Indulás

A projekt előkészítése mindig ugyanez a hat lépés; ha már rutinod van benne, csak a neveket nézd meg.

1. Futtasd le a szkriptet a LocalDB-n: nyisd meg a Visual Studióban (*File → Open → File*), a *Connect* gombbal válaszd a `(localdb)\MSSQLLocalDB` kiszolgálót, majd kattints az *Execute* gombra.
2. Új projekt: *ASP.NET Core Web App (Model-View-Controller)*, .NET 10, a neve `LibraryFinderWeb`.
3. NuGet-csomagok: `Microsoft.EntityFrameworkCore.SqlServer` és `Microsoft.EntityFrameworkCore.Tools`, mindkettőből a legfrissebb **10.0.x** változat.
4. A kapcsolati szöveg (connection string) az `appsettings.json`-ba:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=LibraryFinder;Trusted_Connection=True"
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

- Két controller kell: `TownsController` és `LibrariesController`; mindkettő a konstruktorában kapja meg az `ApplicationDbContext`-et.
- Az oldalak a sablon közös keretét és a Bootstrapet használják; a feliratok magyarok.
- A felső menüben két menüpont van: „Települések” és „Könyvtárak”.

## Oldalak

| cím | mi látható rajta? |
|---|---|
| `/Towns` | a települések ábécérendben, mindegyik mellett a könyvtárainak száma |
| `/Towns/Details/4` | a 4-es azonosítójú település könyvtárai |
| `/Libraries` | az összes könyvtár, fölötte kereső |
| `/Libraries?search=városi` | csak azok a könyvtárak, amelyeknek a nevében szerepel a keresett szöveg |

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a `/Towns` oldalt: táblázat a települések nevével és a könyvtáraik számával, név szerint ábécérendben! Az a település is szerepeljen, ahol nincs könyvtár. |
| 2. | A település neve legyen link a saját oldalára, a `/Towns/Details/…` címre! |
| 3. | A település oldalán a neve legyen a cím, alatta a könyvtárai név szerint ábécérendben: név, cím, és ha szombaton is nyitva van, egy zöld „szombaton is nyitva” címke! |
| 4. | Ha a településen nincs könyvtár, ez álljon ott: „Ezen a településen nincs könyvtár.” Ha nincs ilyen azonosítójú település, a válasz `404 Not Found` legyen! |
| 5. | Készítsd el a `/Libraries` oldalt: táblázat a település nevével, a könyvtár nevével és a címével! Település szerint, azon belül könyvtárnév szerint legyen rendezve. A táblázat fölött álljon a találatok száma. |
| 6. | Tegyél az oldal tetejére keresőmezőt! A keresés `GET` kérést küldjön, a szöveg a cím `search` paraméterébe kerüljön, és a név bármelyik részében keressen. Üres keresésre az összes könyvtár jelenjen meg. |
| 7. | A keresés után a beírt szöveg maradjon a mezőben! Ha nincs találat, a táblázat helyett ez álljon: „Nincs ilyen nevű könyvtár.” |

## Tippek

- Az EF Core a kapcsolt táblát csak akkor tölti be, ha kéred: `Include(t => t.Libraries)`, illetve a másik irányban `Include(l => l.Town)`. Nélküle a darabszám mindenhol 0, a könyvtárak listája pedig `NullReferenceException` hibával leáll.
- Az `Include` után nem használható `FindAsync`; helyette `FirstOrDefaultAsync(t => t.Id == id)`.
- Két szempontú rendezés: `OrderBy(…).ThenBy(…)`.

## Minta a kimenethez

![A települések listája a könyvtárak számával](images/towns.png)

![Almásvár öt könyvtára, kettő mellett a szombati nyitvatartás címkéje](images/town-details.png)

![A „városi” keresés négy találata](images/library-search.png)

A kinézet eltérhet, az adatoknak és a sorrendnek egyezniük kell.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| megnyitod a `/Towns` oldalt | Almásvár 5, Csillagkút 3, Nádasrév 2, Szélmalomfalva 1, Tölgyesháza 3, Zúgópatak 0 |
| Almásvárra kattintasz | 5 könyvtár; az első az Almásvári Városi Könyvtár, az utolsó a Zenei Könyvtár; szombaton kettő van nyitva |
| Zúgópatakra kattintasz | „Ezen a településen nincs könyvtár.” |
| beírod: `/Towns/Details/99` | `404 Not Found` |
| megnyitod a `/Libraries` oldalt | 14 találat; az utolsó sor Tölgyesháza, Tölgyesházi Városi Könyvtár, Piac tér 5. |
| keresés: `szakkönyvtár` | 3 találat: Vármúzeum Szakkönyvtára, Halászati Szakkönyvtár, Erdészeti Szakkönyvtár |
| keresés: `városi` | 4 találat, köztük a Kertvárosi Fiókkönyvtár; a mezőben ott maradt a `városi` |
| keresés: `xyz` | „Nincs ilyen nevű könyvtár.” |
| kitörlöd a mezőt, és újra keresel | megint 14 találat |

## Forrás

Az ötlet a 2020. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_kozep/k_infoism_20maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
