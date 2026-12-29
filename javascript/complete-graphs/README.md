# Hány kézfogás?

**Középhaladó feladat: csúszka, egymásba ágyazott ciklus, ciklussal épített táblázat és rádiógombos villámkérdés.** Ajánlott idő: 60 perc.

Ha öt ember találkozik, és mindenki mindenkivel kezet fog, az tíz kézfogás. És ha tízen vannak? A matematikában ezt teljes gráfnak hívják: minden pontot minden ponttal vonal köt össze. Az oldal és a rajzoló függvény kész, a számolás a te dolgod.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal, a két `script` elemmel együtt; ne változtasd meg |
| [`style.css`](style.css) | a kész stíluslap, benne az `error` és a `success` osztály |
| [`draw.js`](draw.js) | a kész `drawGraph` függvény; csak hívnod kell, átírnod nem |

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `people` | csúszka 2-től 10-ig, induláskor 5 |
| `people-label` | a csúszka mellé kerülő felirat |
| `handshakes` | a kézfogások száma |
| `rows` | a táblázat törzse, egyelőre üres |
| `quiz` | a villámkérdés űrlapja; a rádiógombok neve `answer` |
| `quiz-result` | üres bekezdés a kérdés értékelésének |

A `drawGraph(count, lines)` első paramétere a pontok száma. A második egy tömb, amelynek minden eleme egy pár: melyik két pontot kösse össze. A pontok számozása nullától indul. Próbáld ki a konzolon: `drawGraph(4, [[0, 1], [2, 3]])`

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé.
- Üzenetet az oldalra írj, ne felugró ablakba (`alert`).
- A böngésző konzolján ne legyen hibaüzenet.

## Feladatok

### Számolás és rajz

| # | feladat |
|---|---|
| 1. | Írj `countHandshakes` nevű függvényt, amely egy létszámból visszaadja a kézfogások számát! Mindenki mindenkivel kezet fog, tehát *n* ember mindegyike *n* − 1 másikkal, de így minden kézfogást kétszer számolnánk. |
| 2. | Írj `getPairs` nevű függvényt, amely egy létszámból visszaadja az összes párt a rajzoláshoz! Három embernél ez `[[0, 1], [0, 2], [1, 2]]`. Egy pár csak egyszer szerepeljen, és senki se fogjon kezet önmagával! Két, egymásba ágyazott ciklus kell hozzá. |
| 3. | A csúszka mozgatására frissüljön a felirat („5 fő”), a kézfogások száma és a rajz! Betöltéskor is legyen mindhárom a helyén. |

### Táblázat

| # | feladat |
|---|---|
| 4. | Töltsd fel a táblázatot ciklussal, 2-től 10 főig: soronként a létszám és a kézfogások száma! A HTML-be ne írj sorokat. |

### Villámkérdés

| # | feladat |
|---|---|
| 5. | Az űrlap elküldésekor értékeld a választ! Az oldal ne töltődjön újra. |
| 6. | Ha semmi nincs kiválasztva: „Előbb válassz!”, `error` osztállyal. |
| 7. | Jó válasznál: „Jó válasz!”, `success` osztállyal. A helyes számot ne írd bele a kódba, számoltasd ki a saját függvényeddel! |
| 8. | Rossz válasznál: „Nem ennyi. Nézd meg, mennyivel nő a szám soronként a táblázatban!”, `error` osztállyal. |

## Minta

Az oldal hét főnél:

![A kész oldal hét főnél: hét pont, minden pontot vonal köt össze, 21 kézfogás, alatta a táblázat és a villámkérdés](images/preview.png)

## Ellenőrizd

- Két főnél egyetlen vonal van, tíz főnél 45.
- A rajzon lévő vonalak száma mindig egyezik a kiírt számmal. Ezt a konzolon is megnézheted: `document.querySelectorAll("#drawing line").length`
- A táblázat második oszlopa: 1, 3, 6, 10, 15, 21, 28, 36, 45.

## Forrás

Az ötlet a 2017. májusi emelt szintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_emelt/e_infoism_17maj_fl.pdf). A szöveget, a kérdést és az oldalt átdolgoztuk; a HTML- és CSS-részt készen adjuk, a rajzolást és a táblázatot mi tettük hozzá.
