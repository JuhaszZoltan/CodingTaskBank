# Az év madara

**Kezdő MVC-feladat egyetlen kész táblával: lista és adatlap Razor-nézetekkel.** Ajánlott idő: 60 perc.

A Magyar Madártani és Természetvédelmi Egyesület 1979 óta minden évben meghirdeti az év madarát, hogy ráirányítsa a figyelmet egy-egy fajra. A 2011 és 2026 közötti nyertesek már adatbázisban vannak: készíts hozzájuk weboldalt, amelyen végig lehet nézni a listát, és amelyen minden madárnak saját adatlapja van!

## Az adatbázis

A [`birds-of-the-year.sql`](birds-of-the-year.sql) SQL Server-szkript. Létrehozza a `BirdsOfTheYear` adatbázist, benne a `Birds` táblát 16 madárral. Bármikor újra lefuttathatod, ilyenkor visszaállnak a kiinduló adatok.

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító, az adatbázis adja | `INT IDENTITY`, elsődleges kulcs |
| `Year` | melyik évben volt ez az év madara | `INT`, minden év egyszer szerepel |
| `Name` | a faj magyar neve | `NVARCHAR(50)` |
| `LatinName` | a faj latin neve | `NVARCHAR(50)` |
| `ProtectionValue` | egy példány természetvédelmi értéke forintban | `INT` |
| `IsStrictlyProtected` | `1`: fokozottan védett; `0`: védett | `BIT` |
| `Description` | egy mondat a madárról | `NVARCHAR(200)` |

## Indulás

A projekt előkészítése mindig ugyanez a hat lépés; ha már rutinod van benne, csak a neveket nézd meg.

1. Futtasd le a szkriptet a LocalDB-n: nyisd meg a Visual Studióban (*File → Open → File*), a *Connect* gombbal válaszd a `(localdb)\MSSQLLocalDB` kiszolgálót, majd kattints az *Execute* gombra.
2. Új projekt: *ASP.NET Core Web App (Model-View-Controller)*, .NET 10, a neve `BirdsOfTheYearWeb`.
3. NuGet-csomagok: `Microsoft.EntityFrameworkCore.SqlServer` és `Microsoft.EntityFrameworkCore.Tools`, mindkettőből a legfrissebb **10.0.x** változat.
4. A kapcsolati szöveg (connection string) az `appsettings.json`-ba:

   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=BirdsOfTheYear;Trusted_Connection=True"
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

- Az oldalak a `BirdsController`-hez tartoznak, a nézetek a `Views/Birds` mappában vannak.
- A controller a konstruktorában kapja meg az `ApplicationDbContext`-et.
- Az oldalak a sablon közös keretét (`_Layout.cshtml`) és a Bootstrapet használják; a feliratok magyarok.

## Oldalak

| cím | mi látható rajta? |
|---|---|
| `/Birds` | az összes madár táblázatban, a legutóbbi év van legfelül |
| `/Birds/Details/2` | a 2-es azonosítójú madár adatlapja |

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a `BirdsController` `Index` műveletét (action) és a nézetét: táblázat az évvel, a madár nevével és a természetvédelmi értékkel! Az évek csökkenő sorrendben kövessék egymást. |
| 2. | A természetvédelmi érték ezres tagolással és `Ft` végződéssel, jobbra igazítva jelenjen meg! |
| 3. | A fokozottan védett madarak neve mellett álljon egy piros „fokozottan védett” címke (Bootstrap `badge`)! A többi név mellett ne legyen semmi. |
| 4. | A táblázat fölé írd ki, hány év van a listában, és ebből hányszor nyert fokozottan védett madár! A két számot a program számolja ki. |
| 5. | Készítsd el a `Details` műveletet és a nézetét: a madár neve címként, alatta dőlt betűvel a latin név, a leírás, az év, a védettség szövegesen („védett” vagy „fokozottan védett”) és a természetvédelmi érték! Az oldal alján gomb vezessen vissza a listához. |
| 6. | A listában a madár neve legyen link az adatlapjára! |
| 7. | Ha nincs ilyen azonosítójú madár, a válasz `404 Not Found` legyen, ne kivétel! |
| 8. | Tegyél a felső menübe egy „Az év madarai” menüpontot, amely a listára visz! A sablon két angol menüpontjára nincs szükség. |

## Tippek

- Sorrend: `OrderByDescending`. A lekérdezés végén `ToListAsync` áll; ehhez `using Microsoft.EntityFrameworkCore;` kell.
- Egy sor az elsődleges kulcsa alapján: `FindAsync`. Ha nincs ilyen sor, `null` az eredménye; ekkor a művelet `NotFound()`-ot ad vissza.
- Ezres tagolás: `ToString("N0")`. Az elválasztó a gép területi beállításától függ: magyar Windowson szóköz, angolon vessző.
- A link: `<a asp-action="Details" asp-route-id="…">`.

## Minta a kimenethez

![A madarak listája: 16 sor, 2026-tól 2011-ig, a fokozottan védett madarak neve mellett piros címkével](images/birds-list.png)

![A gyurgyalag adatlapja](images/bird-details.png)

A kinézet eltérhet, az adatoknak és a sorrendnek egyezniük kell.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| megnyitod a `/Birds` oldalt | 16 sor; az első 2026, Énekes rigó, 25 000 Ft; az utolsó 2011, Széncinege, 25 000 Ft |
| megnézed a táblázat fölötti mondatot | 16 év, ebből 7 fokozottan védett madárral |
| megkeresed a két legnagyobb értéket | Kerecsensólyom (2024) és Túzok (2014), 1 000 000 Ft |
| a Gyurgyalag nevére kattintasz | `/Birds/Details/2`: *Merops apiaster*, 2013, fokozottan védett, 100 000 Ft |
| a Cigánycsuk nevére kattintasz | *Saxicola rubicola*, 2021, védett, 25 000 Ft |
| beírod: `/Birds/Details/99` | `404 Not Found` |
| a menüpontra kattintasz a kezdőlapon | a madarak listája |

## Forrás

Az ötlet a 2022. májusi középszintű informatikai ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
