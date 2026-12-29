# Levendulaszüret

**Vizsgaszintű feladat: foglalási felület kész kiszolgálóhoz, listával, adatlappal, űrlappal és hibakezeléssel.** Ajánlott idő: 120 perc.

Egy levendulás gazdaságban a látogatók maguk szedhetik a virágot, de egyszerre csak annyian, ahányan elférnek a sorok között. Készítsd el a foglalási oldalt! A kiszolgáló kész, neked a böngészőben futó rész a dolgod.

![Egy szüret adatlapja: leírás, szabad helyek, foglalási űrlap, az e-mail-cím alatt hibaüzenet](images/lavender-harvest.png)

## A kiszolgáló

A [`server.mjs`](server.mjs) fájlt tedd a projekt gyökerébe, és indítsd el egy külön terminálban. Telepíteni semmit nem kell hozzá, és minden újraindításkor a kezdőállapotból indul:

```bash
node server.mjs
```

A [`proxy.conf.json`](proxy.conf.json) az `src` mappába kerül. Ettől az `/api` kezdetű kéréseket az Angular fejlesztői szervere továbbadja a kiszolgálónak. Az `angular.json` fájlban a `serve` rész `builder` sora alá írd be, utána indítsd újra az `ng serve` parancsot:

```json
"options": {
  "proxyConfig": "src/proxy.conf.json"
},
```

| kérés | válasz |
|---|---|
| `GET /api/slots` | `200`, az összes szüret, nem időrendben |
| `GET /api/slots/{id}` | `200`, egy szüret, leírással és találkozóhellyel; `404`, ha nincs ilyen |
| `POST /api/bookings` | `201`, a kész foglalás; `400`, ha hibás az adat; `409`, ha már nincs elég hely |

Egy szüret a listában, az adatlap ehhez még a `description` és a `meetingPoint` szöveget adja:

```json
{
  "id": 1,
  "fieldName": "Alsó sor",
  "startsAt": "2027-07-01T07:00:00.000Z",
  "capacity": 12,
  "freePlaces": 5,
  "pricePerPerson": 2800
}
```

A `startsAt` UTC szerinti időpont, a `date` pipe a géped időzónájára számolja át.

A foglalás kérése és válasza:

```json
{
  "slotId": 1,
  "name": "Vad Rozi",
  "email": "rozi@pelda.hu",
  "people": 2
}
```

```json
{
  "id": 1001,
  "slotId": 1,
  "name": "Vad Rozi",
  "people": 2,
  "totalPrice": 5600
}
```

Elutasításnál a válasz `title` mezője mondja meg az okot. A `400` ezen felül mezőnként is ad üzenetet:

```json
{
  "title": "A foglalás adatai hibásak.",
  "errors": {
    "name": "A név legalább 3 betű legyen.",
    "people": "1 és 6 közötti egész számot adj meg."
  }
}
```

## Követelmények

- **Angular 22**, a hozzá való **Node.js** (legalább 22.22.3, 24.15 vagy 26) és **TypeScript**. Az ajánlott szerkesztő a **Visual Studio Code** az *Angular Language Service* bővítménnyel. A parancsokat a beépített termináljába írd (**Terminal > New Terminal**):

  ```bash
  ng new lavender-harvest --skip-tests
  cd lavender-harvest
  npm install bootstrap
  ng serve --open
  ```

  Ha az `ng` parancsot nem ismeri fel a gép, előbb telepítsd: `npm install -g @angular/cli`. Ha a PowerShell szerint a szkriptek futtatása le van tiltva, engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A kinézethez **Bootstrap** kell: az `src/styles.css` első sora `@import 'bootstrap/dist/css/bootstrap.min.css';` legyen.
- Az állapotot `signal` tárolja, a belőle kiszámolható értéket `computed` adja, külön ne tárold. A sablonban `@if` és `@for` legyen, ne `*ngIf` és `*ngFor`.
- `any` típus ne legyen a programban. Az osztályok, a változók és a fájlok neve angol, a felület magyar.
- A számok és a dátumok magyar formában jelenjenek meg (tizedesvessző, magyar hónapnév). Ehhez a `LOCALE_ID` értéke `hu`, és az `@angular/common/locales/global/hu` importja is kell.
- A listának és az adatlapnak saját útvonala legyen: `/` és `/slots/:id`. Az űrlap külön komponens.
- A kiszolgáló adatait `interface` írja le. Olvasáshoz `httpResource`, küldéshez `HttpClient` kell.
- Az űrlap *Signal Forms* alapú legyen (`@angular/forms/signals`).
- A kiszolgáló fájlját ne módosítsd.
- Az `ng build` hiba nélkül fusson le. A csomag méretére (*budget*) vonatkozó figyelmeztetés a Bootstrap miatt jelenik meg, az nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | A nyitóoldal sorolja fel a szüreteket **időrendben**: a tábla neve, a nap és az óra magyarul, az ár fejenként és a szabad helyek száma! Ahol nincs hely, ott `betelt` álljon. |
| 2. | Amíg a válasz úton van, ezt jelezd! Ha a lekérés nem sikerül, hibaüzenet és `Újra` gomb jelenjen meg. |
| 3. | Egy jelölőnégyzettel lehessen csak azokat a szüreteket mutatni, amelyeken van még hely! |
| 4. | A listából egy kattintással nyíljon meg a szüret adatlapja a leírással, a találkozóhellyel, az árral és a szabad helyekkel! Ha az azonosító nem létezik, `Nincs ilyen szüret` jelenjen meg, visszavezető hivatkozással. |
| 5. | Az adatlapon legyen foglalási űrlap: név (legalább 3 betű), e-mail-cím és létszám (1–6 közötti egész, de legfeljebb a szabad helyek száma)! A hiba a mező alatt jelenjen meg, de csak azután, hogy a látogató járt a mezőben, vagy megpróbálta elküldeni az űrlapot. Betelt szüretnél űrlap helyett üzenet legyen. |
| 6. | Az űrlap alatt mindig látszódjon a fizetendő összeg, amíg a létszám érvényes! |
| 7. | Küldd el a foglalást! Amíg a válasz úton van, a gomb ne legyen kattintható. Siker után az űrlap helyén a foglalás száma, a létszám és az összeg jelenjen meg, a szabad helyek száma pedig frissüljön. |
| 8. | Ha a kiszolgáló `400`-zal felel, az üzenete az érintett mező alá kerüljön! `409`-nél az űrlap alján jelenjen meg az ok, a szabad helyek száma frissüljön, és a beírt adatok maradjanak meg. Ha a kiszolgáló nem érhető el, közérthető üzenet jelenjen meg. |
| 9. | Ismeretlen címnél saját „nincs ilyen oldal” lap jelenjen meg! |

## Ellenőrizd

| amit teszel | amit látnod kell |
|---|---|
| megnyitod a nyitóoldalt | öt szüret, elöl a *Dombtető*, a *Méhes melletti tábla* betelt |
| bejelölöd a szabad helyeket | négy szüret marad |
| a *Dombtető* űrlapján 3 főt írsz be | hiba a mező alatt: csak 2 hely van; az összeg eltűnik |
| 2 főt írsz be | 6 800 Ft |
| `.invalid` végű e-mail-címmel foglalsz | a kiszolgáló üzenete az e-mail-cím alatt |
| két ablakban nyitod meg a *Dombtetőt*, az egyikben 1, utána a másikban 2 főre foglalsz | a második ablakban üzenet: már csak 1 hely van; az űrlap adatai megmaradtak |
| visszamész a listára | a *Dombtetőnél* 1 szabad hely |
| megnyitod a `/slots/99`, majd a `/kutya` címet | két különböző üzenet |
| leállítod a kiszolgálót, és foglalsz | hibaüzenet, az űrlap használható marad |
