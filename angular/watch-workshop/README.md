# Kattogó Óraműhely

**Haladó feladat: munkalapok teljes kezelése kész kiszolgálóhoz, a címben tárolt szűrővel, közös űrlappal és egységtesztekkel.** Ajánlott idő: 180 perc.

A Kattogó Óraműhelyben minden behozott óráról munkalap készül. Az órásmester a gépén szeretné látni, mi vár javításra, mi van kész, és ki jöhet az órájáért. Készítsd el a nyilvántartás felületét! A kiszolgáló kész, neked a böngészőben futó rész a dolgod.

![A munkalapok listája: állapotszűrő darabszámokkal, keresőmező és táblázat](images/watch-workshop.png)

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

| kérés | mit csinál | elutasítás |
|---|---|---|
| `GET /api/orders` | az összes munkalap | – |
| `GET /api/orders/{id}` | egy munkalap | `404` |
| `POST /api/orders` | új munkalap, `received` állapottal | `400` |
| `PUT /api/orders/{id}` | az adatok módosítása | `400`; `409`, ha az órát már kiadták |
| `PUT /api/orders/{id}/status` | a következő állapotba lépteti | `409`, ha nem ez a következő, vagy ha ár nélkül lenne kész |
| `DELETE /api/orders/{id}` | törlés, a válasz `204` | `409`, ha már dolgoztak rajta |

Egy munkalap; az ár (`price`) hiányozhat, ilyenkor `null`:

```json
{
  "id": 2,
  "customerName": "Kelemen Lenke",
  "watchName": "Fali kakukkos óra",
  "problem": "A kakukk csak félig jön ki.",
  "status": "repairing",
  "price": null,
  "receivedOn": "2026-12-20"
}
```

Az állapotok sorrendje kötött: `received` (átvéve), `repairing` (javítás alatt), `ready` (kész), `handedOver` (kiadva). Új munkalapnál és módosításnál a `customerName`, a `watchName`, a `problem` és a `price` mezőt kell elküldeni, állapotváltásnál ennyit: `{ "status": "repairing" }`.

Elutasításnál a válasz `title` mezője mondja meg az okot. A `400` ezen felül mezőnként is ad üzenetet:

```json
{
  "title": "A munkalap adatai hibásak.",
  "errors": {
    "customerName": "A név legalább 3 betű legyen.",
    "problem": "Írd le legalább 5 betűvel, mi a baj."
  }
}
```

## Követelmények

- **Angular 22**, a hozzá való **Node.js** (legalább 22.22.3, 24.15 vagy 26) és **TypeScript**. Az ajánlott szerkesztő a **Visual Studio Code** az *Angular Language Service* bővítménnyel. A parancsokat a beépített termináljába írd (**Terminal > New Terminal**):

  ```bash
  ng new watch-workshop
  cd watch-workshop
  npm install bootstrap
  ng serve --open
  ```

  Ha az `ng` parancsot nem ismeri fel a gép, előbb telepítsd: `npm install -g @angular/cli`. Ha a PowerShell szerint a szkriptek futtatása le van tiltva, engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A kinézethez **Bootstrap** kell: az `src/styles.css` első sora `@import 'bootstrap/dist/css/bootstrap.min.css';` legyen.
- Az állapotot `signal` tárolja, a belőle kiszámolható értéket `computed` adja, külön ne tárold. A sablonban `@if` és `@for` legyen, ne `*ngIf` és `*ngFor`.
- `any` típus ne legyen a programban. Az osztályok, a változók és a fájlok neve angol, a felület magyar.
- A számok és a dátumok magyar formában jelenjenek meg (tizedesvessző, magyar hónapnév). Ehhez a `LOCALE_ID` értéke `hu`, és az `@angular/common/locales/global/hu` importja is kell.
- Az állapot típusa ne `string` legyen, hanem olyan saját típus, amely csak a négy értéket engedi meg.
- Az új munkalap és a módosítás **ugyanazt az űrlapkomponenst** használja. Az űrlap *Signal Forms* alapú (`@angular/forms/signals`).
- A listán kívül minden oldal csak akkor töltődjön le, amikor megnyitják (`loadComponent`).
- A kiszolgáló fájlját ne módosítsd.
- Az `ng build` hiba nélkül fusson le. A csomag méretére (*budget*) vonatkozó figyelmeztetés a Bootstrap miatt jelenik meg, az nem hiba.

## Feladatok

| # | feladat |
|---|---|
| 1. | A nyitóoldal táblázatban mutassa a munkalapokat: óra, tulajdonos, az átvétel napja, állapot magyarul, ár! Hiányzó árnál gondolatjel álljon. A töltést és a hibát is jelezd, hibánál `Újra` gombbal. |
| 2. | Lehessen állapotra szűrni! Minden szűrő mellett ott a darabszám. |
| 3. | Egy keresőmezővel lehessen a tulajdonos és az óra nevében keresni, a kis- és a nagybetű ne számítson! |
| 4. | A szűrő és a keresőszó **a címben** legyen (`/?status=ready&q=tar`)! Így újratöltés után is megmarad, az adatlapról a böngésző vissza gombjával is a szűrt listára jutsz, és el is lehet küldeni. Ismeretlen állapotnál minden munkalap látszódjon. |
| 5. | A munkalapnak saját oldala legyen (`/orders/:id`), minden adatával! Ismeretlen azonosítónál a kiszolgáló üzenete jelenjen meg. |
| 6. | Az adatlapon egyetlen gomb léptesse a munkalapot a következő állapotba, a felirata mondja meg, mi történik: `Elkezdem a javítást`, `Elkészült`, `Kiadom a tulajdonosnak`! Kiadott óránál ne legyen se léptetés, se módosítás. Ha a kiszolgáló elutasítja a kérést, az oka jelenjen meg. |
| 7. | Készítsd el az új munkalap (`/orders/new`) és a módosítás (`/orders/:id/edit`) oldalát! A név legalább 3 betű, az óra nem lehet üres, a hiba leírása 5–200 betű, az ár üres vagy nem negatív egész. Mentés után a munkalap oldala nyíljon meg. A kiszolgáló `400`-as üzenete az érintett mező alá kerüljön. |
| 8. | Átvett munkalapot lehessen törölni, megerősítés után! Más állapotnál a gomb ne is látszódjon. |
| 9. | Írj egységteszteket! Legalább ezek legyenek bennük: a következő állapot kiszámítása, a szűrés a két feltétellel együtt, és egy kérés, amelyet hamis kiszolgáló (`HttpTestingController`) fogad. |

A projekt teszteléssel együtt jön létre. A kezdő `app.spec.ts` az eredeti nyitóoldalt vizsgálja, ezért írd át vagy töröld. Futtatás: `ng test`.

## Ellenőrizd

| amit teszel | amit látnod kell |
|---|---|
| megnyitod a nyitóoldalt | hat munkalap: 2 átvéve, 2 javítás alatt, 1 kész, 1 kiadva |
| a javítás alattiak között az `inga` szóra keresel, majd újratöltöd az oldalt | egy munkalap, a szűrő és a keresőszó megmaradt |
| megnyitsz egy munkalapot, majd a böngésző vissza gombját használod | ugyanaz a szűrt lista |
| a *Fali kakukkos órára* azt mondod: `Elkészült` | elutasítás: előbb az árat kell megadni |
| megadod az árat (18000), és újra próbálod | 18 000 Ft, az állapot `Kész` |
| most kitörlöd az árat, és mented | a kiszolgáló üzenete az ár alatt |
| kiadod a tulajdonosnak | eltűnnek a gombok |
| új munkalapot veszel fel, majd törlöd | előbb a saját oldala nyílik meg, törlés után újra hat munkalap van |
| megnyitod az `/orders/99` és a `/?status=kutya` címet | üzenet, illetve a teljes lista |
