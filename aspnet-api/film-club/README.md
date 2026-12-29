# Filmklub

**Vizsgaszintű REST API három kapcsolt táblával: filmek kezelése, szavazás és üzleti szabályok 409-es válasszal.** Ajánlott idő: 100 perc.

A filmklub hétfőnként vetít. Hogy mit, arról eddig egy cetlikkel teleragasztott tábla döntött, amelyről mindig ugyanannak a tagnak a cetlijei tűntek el. Mostantól mindenki a telefonján szavaz: egy filmre egyszer, és egyszerre legfeljebb három filmre. Az adatbázis már kész, a REST API a te feladatod.

## Az adatbázis

A [`film-club.sql`](film-club.sql) SQL Server-szkript. Létrehozza a `FilmClub` adatbázist három táblával; 9 film, 7 tag és 22 szavazat van benne. Bármikor újra lefuttathatod: visszaállítja a kiinduló adatokat.

**Films** (filmek)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Title` | a film címe | `NVARCHAR(80)` |
| `ReleaseYear` | melyik évben készült | `INT` |
| `LengthMinutes` | hossza percben | `INT` |
| `IsScreened` | `1`: a klub már levetítette | `BIT` |

**Members** (tagok)

| oszlop | jelentése | típus |
|---|---|---|
| `Id` | azonosító | `INT IDENTITY`, elsődleges kulcs |
| `Name` | a tag neve | `NVARCHAR(50)` |

**Votes** (szavazatok)

| oszlop | jelentése | típus |
|---|---|---|
| `FilmId` | melyik filmre | `INT`, idegen kulcs: `Films.Id` |
| `MemberId` | ki szavazott | `INT`, idegen kulcs: `Members.Id` |
| `VotedOn` | melyik napon | `DATE` |

A `Votes` elsődleges kulcsa a `FilmId` és a `MemberId` együtt.

## Követelmények

- **.NET 10** *ASP.NET Core Web API* projekt, controllerekkel (*Use controllers*), a neve `FilmClubApi`.
- **Database-first:** az entitásosztályokat és az `ApplicationDbContext`-et a `Scaffold-DbContext` generálja a `Models` és a `Data` mappába. A kapcsolati szöveg egy helyen, az `appsettings.json`-ban van. A generált fájlokat kézzel nem módosítod.
- A végpontok a `FilmsController`-ben vannak, a közös útvonaluk `/api/films`. Az azonosítók az útvonalban `{id:int}` alakúak.
- A kérések és a válaszok **DTO-k**.
- A hibaüzenetek magyarok. Hibás adatra `400`, szabályba ütköző kérésre `409` a válasz, soha nem `500`.
- A projekt `.http` fájljában minden végpontra van egy jó és egy rossz kérés, fölötte megjegyzésben a várt státuszkóddal. Le is futtatod őket.

## Végpontok

| Metódus | Útvonal | Mit csinál? | Siker | Hiba |
|---|---|---|---|---|
| `GET` | `/api/films` | az összes film, mindegyik a szavazatai számával; a legtöbb szavazat elöl, egyenlőségnél cím szerint | 200 | |
| `GET` | `/api/films?maxMinutes=95` | ugyanez, de csak a legfeljebb ilyen hosszú filmek | 200 | |
| `GET` | `/api/films/{id}` | egy film, a szavazók nevével (névsorban) | 200 | 404 |
| `POST` | `/api/films` | új film; az új filmet még nem vetítették le | 201 | 400 |
| `PUT` | `/api/films/{id}` | a film összes adatának cseréje, a levetítettséggel együtt | 204 | 400, 404 |
| `DELETE` | `/api/films/{id}` | a film törlése, ha még senki nem szavazott rá | 204 | 404, 409 |
| `POST` | `/api/films/{id}/votes` | egy tag szavaz a filmre | 204 | 400, 404, 409 |
| `DELETE` | `/api/films/{id}/votes/{memberId}` | a tag visszavonja a szavazatát | 204 | 404 |
| `GET` | `/api/films/next` | **szorgalmi:** a következő vetítés filmje | 200 | 404 |

**A film adatai** (a `POST` és a `PUT` törzsében)

| mező | szabály | hibaüzenet |
|---|---|---|
| `title` | kötelező, legfeljebb 80 karakter | „A cím megadása kötelező.” / „A cím legfeljebb 80 karakter lehet.” |
| `releaseYear` | 1895 és 2100 között | „Az év 1895 és 2100 között lehet.” |
| `lengthMinutes` | 1 és 600 között | „A hossz 1 és 600 perc között lehet.” |
| `isScreened` | csak a `PUT`-ban; a `POST`-ban nincs ilyen mező | |

**A szavazás szabályai.** A törzsben egyetlen mező van: `memberId`. Ebben a sorrendben ellenőrizd:

| # | mi a baj? | válasz | üzenet |
|---|---|---|---|
| 1. | hiányzik a `memberId` | `400` | „Add meg, ki szavaz.” |
| 2. | nincs ilyen film | `404` | |
| 3. | nincs ilyen tag | `400`, a `MemberId` mezőnél | „Nincs ilyen klubtag.” |
| 4. | a filmet már levetítették | `409` | „Ezt a filmet a klub már levetítette.” |
| 5. | a tag már szavazott erre a filmre | `409` | „Erre a filmre ez a tag már szavazott.” |
| 6. | a tagnak már három élő szavazata van | `409` | „Egy tag egyszerre legfeljebb három filmre szavazhat.” |

Élő szavazat az, amely még le nem vetített filmre szól. Vetítés után a rá szavazók tehát újra szavazhatnak valami másra.

Ha a törlendő filmre már szavaztak, a válasz `409`: „Erre a filmre már szavaztak, ezért nem törölhető.”

## Feladatok

| # | feladat |
|---|---|
| 1. | Hozd létre az adatbázist a LocalDB-n, a projektet, és generáld le az osztályokat! |
| 2. | Írd meg a filmek listáját a szavazatok számával és a megadott sorrenddel! |
| 3. | Egészítsd ki a listát az elhagyható `maxMinutes` szűrővel! |
| 4. | Írd meg az egy filmet visszaadó végpontot, benne a szavazók nevével! |
| 5. | Írd meg az új film felvételét és a film módosítását, ellenőrzött adatokkal! |
| 6. | Írd meg a törlést! Szavazattal rendelkező filmre `409` a válasz. |
| 7. | Írd meg a szavazást, mind a hat szabállyal! A `VotedOn` a mai nap. |
| 8. | Írd meg a szavazat visszavonását! Ha nem volt ilyen szavazat, `404` a válasz. |
| 9. | Írd meg és futtasd le a `.http` fájlt! |
| \* | Szorgalmi: a `/api/films/next` a még le nem vetített filmek közül a legtöbb szavazatot kapottat adja vissza, egyenlőségnél a rövidebbet. Ha egyetlen ilyen filmre sincs szavazat, `404` a válasz. |

## Tippek

- A listában a szavazatok száma a `Select`-en belül `f.Votes.Count`. Rendezni a `Select` után is lehet, a DTO mezője szerint.
- A hiányzó `memberId` csak akkor derül ki, ha a DTO-ban `int?` a típusa. Kérdőjel nélkül `0` lesz belőle.
- A `400`, amelyet az adatbázis alapján te állapítasz meg: `ModelState.AddModelError(nameof(input.MemberId), "…")`, majd `return ValidationProblem(ModelState);`
- A `409`: `return Problem(detail: "…", statusCode: StatusCodes.Status409Conflict);`
- Összetett kulcsnál a `FindAsync` a kulcs oszlopainak sorrendjében várja az értékeket: `FindAsync(id, memberId)`.
- A 6. szabályhoz a szavazatból a filmig is el lehet jutni: `v.Film.IsScreened`.

## Minta a válaszokhoz

A `GET /api/films/1` válasza:

```json
{
  "id": 1,
  "title": "A világítótorony macskája",
  "releaseYear": 1987,
  "lengthMinutes": 94,
  "isScreened": false,
  "votes": 3,
  "voters": [ "Barta Imola", "Deák Hanna", "Halmi Zoé" ]
}
```

Egy szabályba ütköző szavazat válasza (részlet):

```json
{
  "title": "Conflict",
  "status": 409,
  "detail": "Egy tag egyszerre legfeljebb három filmre szavazhat."
}
```

## Ellenőrizd

A kiinduló adatokkal, ebben a sorrendben. A mezők sorrendje és a szóközök eltérhetnek.

| Kérés | Törzs | Várt válasz |
|---|---|---|
| `GET /api/films` | | `200`, 9 film; az első három: Éjféli villamos (5 szavazat), Hét perc Szegedig (4), Zöld eső (4); az utolsó a Csend a stúdióban (0) |
| `GET /api/films?maxMinutes=95` | | `200`, 4 film: Hét perc Szegedig, A világítótorony macskája, Nagyanyám rakétája, A tizenharmadik szék |
| `GET /api/films/7` | | `200`, a `votes` 0, a `voters` üres tömb |
| `GET /api/films/99` | | `404` |
| `GET /api/films/next` (szorgalmi) | | `200`, Hét perc Szegedig |
| `POST /api/films` | `{ "title": "Három bőrönd", "releaseYear": 2017, "lengthMinutes": 92 }` | `201`, az `id` 10, az `isScreened` értéke `false`, a `votes` 0 |
| `POST /api/films` | `{ "title": "", "releaseYear": 17, "lengthMinutes": 0 }` | `400`, mindhárom mezőhöz tartozik üzenet |
| `PUT /api/films/9` | `{ "title": "A tizenharmadik szék", "releaseYear": 1962, "lengthMinutes": 74, "isScreened": false }` | `204` |
| `PUT /api/films/99` | `{ "title": "Semmi", "releaseYear": 2000, "lengthMinutes": 90, "isScreened": false }` | `404` |
| `POST /api/films/7/votes` | `{ "memberId": 6 }` | `204`, másodszorra `409`, „Erre a filmre ez a tag már szavazott.” |
| `POST /api/films/7/votes` | `{ "memberId": 1 }` | `409`, „Egy tag egyszerre legfeljebb három filmre szavazhat.” |
| `POST /api/films/2/votes` | `{ "memberId": 7 }` | `409`, „Ezt a filmet a klub már levetítette.” |
| `POST /api/films/7/votes` | `{ "memberId": 99 }` | `400`, „Nincs ilyen klubtag.” |
| `POST /api/films/7/votes` | `{ }` | `400`, „Add meg, ki szavaz.” |
| `POST /api/films/99/votes` | `{ "memberId": 1 }` | `404` |
| `DELETE /api/films/7` | | `409`, „Erre a filmre már szavaztak, ezért nem törölhető.” |
| `DELETE /api/films/7/votes/6` | | `204`, másodszorra `404` |
| `DELETE /api/films/7` | | `204`, másodszorra `404` |
| `PUT /api/films/3` | `{ "title": "Hét perc Szegedig", "releaseYear": 2014, "lengthMinutes": 81, "isScreened": true }` | `204` |
| `POST /api/films/9/votes` | `{ "memberId": 1 }` | `204`: az 1-es tagnak a vetítés után újra van szabad szavazata |
| `GET /api/films/next` (szorgalmi) | | `200`, Zöld eső |
