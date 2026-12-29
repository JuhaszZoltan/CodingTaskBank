# Csomagautomata

**Haladó REST API: a legkisebb megfelelő rekesz kiválasztása, átvételi kód, zárolás és egyszerre érkező kérések.** Ajánlott idő: 120 perc.

Hét rekesz, egy képernyő, és kint esik az eső. A futár beteszi a csomagot, a címzett hat számjeggyel kiveszi. Ennyit lát belőle, aki előtte áll. A kiszolgálónak viszont azt is el kell döntenie, melyik rekeszbe férjen a csomag, mi legyen, ha valaki találgatja a kódot, és mi történjen, ha két futár ugyanabban a pillanatban nyomja meg a gombot. Az adatbázis már kész, a REST API a te feladatod.

## Az adatbázis

A [`parcel-locker.sql`](parcel-locker.sql) SQL Server-szkript. Létrehozza a `ParcelLocker` adatbázist két táblával; 7 rekesz és 5 csomag van benne, a csomagokból 3 még az automatában vár. Bármikor újra lefuttathatod. A napokat a futtatás napjához igazítja, ezért mindig ugyanazt a helyzetet kapod.

**Compartments** (rekeszek)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Code` | a rekesz felirata: `A1`, `B2` | `NVARCHAR(3)`, egyedi |
| `Size` | 1: S, 2: M, 3: L | `TINYINT` |

**Parcels** (csomagok)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `CompartmentId` | melyik rekeszben van (vagy volt) | `INT`, idegen kulcs: `Compartments.Id` |
| `RecipientName` | a címzett neve | `NVARCHAR(50)` |
| `Size` | 1: S, 2: M, 3: L | `TINYINT` |
| `PickupCode` | átvételi kód, hat számjegy | `CHAR(6)` |
| `FailedAttempts` | hány hibás kódot írtak be hozzá | `INT` |
| `ArrivedAt` | mikor tette be a futár | `DATETIME2(0)` |
| `PickedUpAt` | mikor vették ki | `DATETIME2(3)`; `NULL`: még bent van |

A rekeszről nincs feljegyezve, hogy szabad-e: akkor szabad, ha nincs olyan csomagja, amelyet még nem vettek ki. Egy egyedi megkötés arról is gondoskodik, hogy egy rekeszben egyszerre csak egy ilyen csomag lehessen. Ha a kód mégis egy másodikat próbálna beszúrni, a mentés kivételt dob.

## Követelmények

- **.NET 10** *ASP.NET Core Web API* projekt, controllerekkel, a neve `ParcelLockerApi`. Az osztályokat a `Scaffold-DbContext` generálja, kézzel nem módosítod őket.
- Két controller: `CompartmentsController` és `ParcelsController`. A kérések és a válaszok **DTO-k**.
- A JSON-ban a méret mindig betű: `"S"`, `"M"` vagy `"L"`.
- Az átvételi kód **egyetlen** válaszban szerepel: abban, amelyet a futár a csomag betételekor kap. A csomag adatai között nem adod ki.
- A hibaüzenetek magyarok. Soha, egyszerre érkező kéréseknél sem lehet `500` a válasz.
- A projekt `.http` fájljában minden végpontra van egy jó és egy rossz kérés, fölötte megjegyzésben a várt státuszkóddal.

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/compartments` | a rekeszek a feliratuk szerint: felirat, méret, szabad-e | 200 | |
| `GET` | `/api/parcels/{id}` | egy csomag: azonosító, címzett, méret, a rekesz felirata, érkezés, átvétel; a kód nélkül | 200 | 404 |
| `POST` | `/api/parcels` | a futár beteszi a csomagot; a válasz a rekesz felirata és az átvételi kód | 201 | 400, 409 |
| `POST` | `/api/parcels/{id}/pickup` | a címzett a kóddal átveszi; a válasz a kinyíló rekesz felirata | 200 | 400, 403, 404, 409 |
| `GET` | `/api/parcels/overdue?days=3` | a legalább `days` napja váró csomagok, a legrégebbi elöl | 200 | 400 |

### A csomag betétele

A törzs két mezője:

| mező | szabály | hibaüzenet |
|---|---|---|
| `recipientName` | kötelező, legfeljebb 50 karakter | „A címzett nevét meg kell adni.” / „A név legfeljebb 50 karakter lehet.” |
| `size` | kötelező; `S`, `M` vagy `L` | „A csomag méretét meg kell adni.” / „A méret S, M vagy L lehet.” |

- A csomag a **legkisebb** szabad rekeszbe kerül, amelybe belefér; azonos méretnél a felirat dönt. Kis csomag kerülhet nagyobb rekeszbe, nagy csomag kisebbe nem.
- Ha nincs ilyen rekesz: `409`, „Ekkora csomagnak most nincs szabad rekesz.”
- Az átvételi kód véletlen, pontosan hat számjegy, és nullával is kezdődhet.
- **Két egyszerre érkező csomag** nem kaphatja ugyanazt a rekeszt. Amelyik lemarad róla, annak a program keres másikat, és csak akkor `409` a válasz, ha már tényleg nincs.

### Az átvétel

A törzs egyetlen mezője a `pickupCode`. Ebben a sorrendben ellenőrizd:

| # | mi a baj? | válasz | üzenet |
|---|---|---|---|
| 1. | a kód hiányzik, vagy nem hat számjegy | `400` | „Add meg az átvételi kódot.” / „Az átvételi kód hat számjegy.” |
| 2. | nincs ilyen csomag | `404` | |
| 3. | már átvették | `409` | „Ezt a csomagot már átvették.” |
| 4. | már három hibás kódot írtak be hozzá | `403`, a **jó** kódra is | „Három hibás kód után a csomag zárolva van.” |
| 5. | rossz a kód | `403`, és eggyel nő a hibás kódok száma | „Hibás átvételi kód.” |

### A régóta váró csomagok

A `days` elhagyható, ilyenkor 3. Az érkezés napjától eltelt **naptári napokat** jelenti, az óra nem számít: a tegnapi csomag egy napja vár. Csak 1 és 60 közötti érték fogadható el („A napok száma 1 és 60 között lehet.”). A válaszban a csomag azonosítója, a címzett neve, a rekesz felirata és a várakozás napjai (`days`) szerepelnek.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre az adatbázist a LocalDB-n, a projektet, és generáld le az osztályokat! |
| 2. | Írd meg a rekeszek listáját! |
| 3. | Írd meg az egy csomagot visszaadó végpontot! Nézd meg a választ: nincs benne az átvételi kód? |
| 4. | Írd meg a csomag betételét, egyelőre egyetlen futárra gondolva! |
| 5. | Írd meg az átvételt, mind az öt szabállyal! |
| 6. | Írd meg a régóta váró csomagok listáját! |
| 7. | Próbáld ki, mi történik, ha tíz futár egyszerre küld csomagot (lásd lent), és javítsd ki a 4. feladat megoldását! |
| 8. | Írd meg és futtasd le a `.http` fájlt! |
| \* | Szorgalmi: húsz egyszerre elküldött, különböző kódból is legfeljebb hármat vizsgáljon meg a program. |

## Tippek

- A szabad rekesz feltétele a lekérdezésben: `!c.Parcels.Any(p => p.PickedUpAt == null)`.
- A `Random` kiszámítható, kódhoz ne azt használd. A `RandomNumberGenerator.GetInt32(0, 1_000_000)` (`System.Security.Cryptography`) nem az, a `ToString("D6")` pedig pótolja az elejéről hiányzó nullákat.
- A `403`-hoz ne a `Forbid()` metódust hívd: az a beállított beléptetést keresi, ami itt nincs, és `500` lesz belőle. A `Problem(detail: "…", statusCode: StatusCodes.Status403Forbidden)` jó.
- Ha két kérés ugyanazt a rekeszt választja, a második `SaveChangesAsync` hívása `DbUpdateException` kivételt dob. Kapd el, ürítsd ki a követett objektumokat (`context.ChangeTracker.Clear()`), és keress új rekeszt.
- A szorgalmihoz: a „megnézem, hányszor hibázott”, aztán „növelem” két külön lépés, és a kettő közé befér a többi kérés. Az `ExecuteUpdateAsync` egyetlen utasításban ellenőriz és növel, és azt is megmondja, hány sort módosított.

## Minta a válaszokhoz

A `GET /api/compartments` válaszának első két eleme:

```json
[
  { "code": "A1", "size": "S", "isFree": true },
  { "code": "A2", "size": "S", "isFree": false }
]
```

A `POST /api/parcels` válasza, ha a törzs `{ "recipientName": "Molnár Bálint", "size": "S" }`. A kód nálad más lesz:

```json
{
  "id": 6,
  "compartment": "A1",
  "pickupCode": "546450"
}
```

Sikeres átvételnél a válasz a kinyíló rekesz:

```json
{ "compartment": "B1" }
```

A `GET /api/parcels/overdue` válasza:

```json
[
  { "id": 3, "recipientName": "Pintér Dorka", "compartment": "A2", "days": 5 },
  { "id": 4, "recipientName": "Rácz Botond", "compartment": "B1", "days": 4 }
]
```

## Ellenőrizd

A kiinduló adatokkal, ebben a sorrendben. A mezők sorrendje és a szóközök eltérhetnek.

| Kérés | Törzs | Várt válasz |
|---|---|---|
| `GET /api/compartments` | | `200`, 7 rekesz; szabad: A1, A3, B2, C2 |
| `GET /api/parcels/3` | | `200`, Pintér Dorka, `S`, A2, a `pickedUpAt` értéke `null`; kód nincs benne |
| `GET /api/parcels/99` | | `404` |
| `GET /api/parcels/overdue?days=5` | | `200`, 1 csomag: Pintér Dorka |
| `GET /api/parcels/overdue?days=0` | | `400`, „A napok száma 1 és 60 között lehet.” |
| `POST /api/parcels` | `{ "recipientName": "Molnár Bálint", "size": "S" }` | `201`, az `id` 6, a rekesz A1 |
| `POST /api/parcels` | `{ "recipientName": "", "size": "XL" }` | `400`, mindkét mezőhöz tartozik üzenet |
| `POST /api/parcels` | `{ "recipientName": "Bakó Csenge", "size": "M" }` | `201`, a rekesz B2 |
| `POST /api/parcels` | `{ "recipientName": "Szűcs Olivér", "size": "M" }` | `201`, a rekesz C2: közepes már nincs, a nagyba belefér |
| `POST /api/parcels` | `{ "recipientName": "Pál Nóra", "size": "M" }` | `409`, „Ekkora csomagnak most nincs szabad rekesz.” |
| `POST /api/parcels/4/pickup` | `{ "pickupCode": "111111" }` | `403`, „Hibás átvételi kód.” |
| `POST /api/parcels/4/pickup` | `{ "pickupCode": "12ab" }` | `400`, „Az átvételi kód hat számjegy.” |
| `POST /api/parcels/4/pickup` | `{ "pickupCode": "066971" }` | `200`, a rekesz B1; másodszorra `409`, „Ezt a csomagot már átvették.” |
| `POST /api/parcels/99/pickup` | `{ "pickupCode": "111111" }` | `404` |
| `POST /api/parcels/5/pickup` | `{ "pickupCode": "111111" }` | `403`, „Hibás átvételi kód.” Ez volt a harmadik hiba. |
| `POST /api/parcels/5/pickup` | `{ "pickupCode": "392718" }` | `403`, „Három hibás kód után a csomag zárolva van.” |
| `GET /api/compartments` | | `200`; szabad: A3, B1 |

### Tíz futár egyszerre

Futtasd le újra az SQL-szkriptet, hogy négy rekesz legyen szabad. Nyisd meg a böngészőben a `/api/compartments` címet, és az F12 *Console* lapján futtasd ezt:

```javascript
const send = number => fetch("/api/parcels", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ recipientName: `Próba ${number}`, size: "S" })
}).then(response => response.status);
await Promise.all([...Array(10).keys()].map(send));
```

A válasz tíz szám valamilyen sorrendben: négyszer `201`, hatszor `409`. Ha `500` is van köztük, két futár ugyanazt a rekeszt kapta volna, és a második kérés elszállt.

A szorgalmihoz futtasd le újra a szkriptet, majd a konzolon ezt:

```javascript
const guess = number => fetch("/api/parcels/3/pickup", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ pickupCode: String(number).padStart(6, "0") })
}).then(response => response.json()).then(answer => answer.detail);
await Promise.all([...Array(20).keys()].map(guess));
```

Pontosan három „Hibás átvételi kód.” legyen benne, a többi „Három hibás kód után a csomag zárolva van.”
