# Bolygómérleg

**Kezdő feladat: egyoldalas alkalmazás signalokkal, listával, szűréssel, rendezéssel és feltételes megjelenítéssel.** Ajánlott idő: 60 perc.

Egy fürdőszobamérleg valójában azt méri, mekkora erővel nyomod. A Holdon ezért sokkal kevesebbet mutatna, a Jupiteren jóval többet, pedig te ugyanaz maradtál. Készíts egyoldalas alkalmazást, amely ezt kiszámolja!

![A kész oldal: egy számmező, egy jelölőnégyzet, egy gomb és kilenc kártya](images/planet-scale.png)

## A forrásfájl

A [`planets.ts`](planets.ts) kilenc égitest adatait tartalmazza. Másold az `src/app` mappába.

| tulajdonság | jelentése |
|---|---|
| `id` | azonosító |
| `name` | az égitest neve |
| `gravity` | nehézségi gyorsulás m/s²-ben |
| `hasSolidSurface` | van-e szilárd felszíne |

Az óriásbolygóknak nincs szilárd felszínük, náluk a felső légkör egy kijelölt szintjére vonatkozik az adat. Az értékek kerekítettek, a [NASA táblázatából](https://nssdc.gsfc.nasa.gov/planetary/factsheet/index.html) valók.

## Követelmények

- **Angular 22**, a hozzá való **Node.js** (legalább 22.22.3, 24.15 vagy 26) és **TypeScript**. Az ajánlott szerkesztő a **Visual Studio Code** az *Angular Language Service* bővítménnyel. A parancsokat a beépített termináljába írd (**Terminal > New Terminal**):

  ```bash
  ng new planet-scale --skip-tests
  cd planet-scale
  npm install bootstrap
  ng serve --open
  ```

  Ha az `ng` parancsot nem ismeri fel a gép, előbb telepítsd: `npm install -g @angular/cli`. Ha a PowerShell szerint a szkriptek futtatása le van tiltva, engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A kinézethez **Bootstrap** kell: az `src/styles.css` első sora `@import 'bootstrap/dist/css/bootstrap.min.css';` legyen.
- Az állapotot `signal` tárolja, a belőle kiszámolható értéket `computed` adja, külön ne tárold. A sablonban `@if` és `@for` legyen, ne `*ngIf` és `*ngFor`.
- `any` típus ne legyen a programban. Az osztályok, a változók és a fájlok neve angol, a felület magyar.
- A számok és a dátumok magyar formában jelenjenek meg (tizedesvessző, magyar hónapnév). Ehhez a `LOCALE_ID` értéke `hu`, és az `@angular/common/locales/global/hu` importja is kell.
- Kiszolgáló, útvonal és külön komponens most nem kell, minden elfér az `App` komponensben.
- Rendezni másolatot rendezz: `[...tömb].sort(…)`. A `toSorted` metódust az új projekt alapbeállításai mellett a fordító nem ismeri.

## Feladatok

| # | feladat |
|---|---|
| 1. | Jeleníts meg minden égitestet egy-egy kártyán! Nagy képernyőn három, telefonon egy kártya legyen egy sorban. |
| 2. | Legyen egy számmező a földi súlynak, a kezdőértéke 60 kg! Minden kártyán jelenjen meg, mennyit mutatna ott a mérleg: `súly · gravity / 9,8`, egy tizedesjegyre. Gépelés közben azonnal frissüljön! |
| 3. | Ahol a mérleg kevesebbet mutat, mint a Földön, a kártya kerete legyen zöld, ahol többet, ott piros! Szöveggel is írd ki: `könnyebbnek éreznéd magad`, `nehezebbnek éreznéd magad`, a Földnél pedig `mint itthon`. |
| 4. | Egy jelölőnégyzettel lehessen csak azokat az égitesteket mutatni, amelyeknek van szilárd felszínük! |
| 5. | Egy gomb rendezze a kártyákat a legkönnyebbtől a legnehezebbig, újabb kattintásra pedig jöjjön vissza az eredeti sorrend! A gomb felirata mindig azt mondja meg, mi fog történni. |
| 6. | A kártyák fölött egy mondat mondja meg, hol mutatna a mérleg a legkevesebbet és hol a legtöbbet! Csak az éppen látható kártyák számítsanak. |
| 7. | Ha a mező üres, vagy az érték nem 0-nál nagyobb, vagy 300-nál több, a kártyák helyén figyelmeztetés jelenjen meg! |

## Ellenőrizd

| amit teszel | amit látnod kell |
|---|---|
| megnyitod az oldalt | Merkúr 22,7 kg, Hold 9,8 kg, Jupiter 141,4 kg |
| 80-at írsz a mezőbe | Vénusz 72,7 kg, Mars 30,2 kg |
| bejelölöd a szilárd felszínt | öt kártya marad, a mondat szerint a legtöbbet a Földön mutatná |
| ezután rendezel | Hold, Merkúr, Mars, Vénusz, Föld |
| újra a gombra kattintasz | Merkúr, Vénusz, Föld, Hold, Mars |
| kitörlöd a mezőt | eltűnnek a kártyák, megjelenik a figyelmeztetés |
