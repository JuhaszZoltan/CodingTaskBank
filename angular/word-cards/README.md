# Szókártyák

**Középhaladó feladat: együttműködő komponensek, közös adat service-ben, űrlap és mentés a böngészőben.** Ajánlott idő: 90 perc.

A szókártya egyik oldalán az angol szó áll, a másikon a jelentése. Amit tudsz, félreteszed, amit nem, az visszakerül a pakli aljára. Készíts alkalmazást, amellyel informatikai szavakat lehet így tanulni, és amely másnap is emlékszik arra, hol tartottál!

![A kész oldal: témakörgombok, haladásjelző, egy megfordított szókártya és az új szó űrlapja](images/word-cards.png)

## A forrásfájl

A [`words.ts`](words.ts) a `Word` típust, a témaköröket a magyar nevükkel, és tíz kezdő szót tartalmaz. Másold az `src/app` mappába. A `known` azt jelzi, megtanultad-e már a szót.

## Követelmények

- **Angular 22**, a hozzá való **Node.js** (legalább 22.22.3, 24.15 vagy 26) és **TypeScript**. Az ajánlott szerkesztő a **Visual Studio Code** az *Angular Language Service* bővítménnyel. A parancsokat a beépített termináljába írd (**Terminal > New Terminal**):

  ```bash
  ng new word-cards --skip-tests
  cd word-cards
  npm install bootstrap
  ng serve --open
  ```

  Ha az `ng` parancsot nem ismeri fel a gép, előbb telepítsd: `npm install -g @angular/cli`. Ha a PowerShell szerint a szkriptek futtatása le van tiltva, engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A kinézethez **Bootstrap** kell: az `src/styles.css` első sora `@import 'bootstrap/dist/css/bootstrap.min.css';` legyen.
- Az állapotot `signal` tárolja, a belőle kiszámolható értéket `computed` adja, külön ne tárold. A sablonban `@if` és `@for` legyen, ne `*ngIf` és `*ngFor`.
- `any` típus ne legyen a programban. Az osztályok, a változók és a fájlok neve angol, a felület magyar.
- Az adatok egy service-ben legyenek (`WordStore`). A komponensek a szavakat csak a metódusain keresztül módosíthatják, a tömböt közvetlenül nem.
- Legalább három saját komponens legyen az `App` mellett: a kártya, a témakörválasztó és az új szó űrlapja.
- A **kártya nem ismeri a service-t**: a szót `input` adja neki, a választ `output` jelzi. A témakörválasztó `model` segítségével kapcsolódjon a szülőjéhez.
- Kiszolgáló és útvonal most nem kell.

## Feladatok

| # | feladat |
|---|---|
| 1. | Mutasd meg az első olyan szót, amelyet még nem tudsz! A kártyán az angol szó és a témakör látszódjon, a jelentése ne. |
| 2. | A `Megfordítom` gomb után jelenjen meg a magyar jelentés, és két gomb: `Tudtam`, `Még nem`! Válasz után a következő szó jöjjön, a kártya angol oldalával. |
| 3. | A `Tudtam` megtanultnak jelöli a szót. A `Még nem` a sor végére teszi, így később újra sorra kerül. |
| 4. | Írd ki, hány szót tudsz már és hányból, és mutasd haladásjelzővel (`progress`) is! |
| 5. | Lehessen témakörre szűrni! A kártya, a számok és a haladásjelző is csak a kiválasztott témakörre vonatkozzon. |
| 6. | Ha a témakörben minden szót tudsz, a kártya helyén ezt írd ki, és tegyél mellé egy `Újrakezdem` gombot! A gomb csak a kiválasztott témakör szavait tegye újra ismeretlenné. |
| 7. | Űrlappal lehessen új szót felvenni! Egyik mező sem lehet üres, csupa szóköz sem. Ami már szerepel, azt ne lehessen újra felvenni; a kis- és a nagybetű, valamint a szélső szóköz nem számít. A hiba a mező alatt jelenjen meg, sikeres felvétel után ürüljenek ki a szövegmezők! |
| 8. | A szavak és a haladás a `localStorage`-ban is maradjon meg! Ha a mentett adat sérült, az alkalmazás a kezdő szavakkal induljon, ne álljon le. |

## Ellenőrizd

| amit teszel | amit látnod kell |
|---|---|
| megnyitod az oldalt | `loop`, a jelentése nélkül, és `0 / 10` |
| megfordítod, majd `Még nem` | `to fetch` jön, továbbra is `0 / 10` |
| megfordítod, majd átváltasz a `Hardver` témakörre | `fan` látszik, a jelentése **nem**, és `0 / 3` |
| két szót tudsz, az utolsóra azt mondod: `Még nem` | ugyanaz a szó jön újra, az angol oldalával |
| azt is megtanulod | a kártya helyén a kész üzenet, `3 / 3` |
| újratöltöd az oldalt | `3 / 10`, a `Mind` témakörrel |
| felveszed a ` LOOP ` szót | hibaüzenet: már szerepel |
| felveszel egy új hardveres szót | `3 / 11`, a mezők üresek, hibaüzenet nélkül |
