# Sóoldat

**Középhaladó feladat: két beviteli mezőből gépelés közben számolt tömegszázalék, üzenetekkel és telítettségjelzővel.** Ajánlott idő: 60 perc.

Mennyi só oldódik fel egy pohár vízben, és hány százalékos lesz az oldat? Egy kémiaoldal számolója erre válaszolna, de a mezői még nem csinálnak semmit. Írd meg hozzá a JavaScriptet úgy, hogy már gépelés közben mutassa az eredményt!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal |
| [`style.css`](style.css) | a kész stíluslap, benne a `warning` osztály |
| [`background.jpg`](images/background.jpg), [`flasks.jpg`](images/flasks.jpg), [`flask.png`](images/flask.png) | az oldal képei |

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `salt`, `water` | a só és a víz tömegének mezője, grammban |
| `percent` | az eredmény helye, induláskor kérdőjel |
| `message` | üres bekezdés az üzeneteknek |
| `saturation` | a telítettség jelzője (`progress`), 0 és 1 közötti értékkel |

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé. A HTML-ben csak a `script` elemet kell hozzáadnod.
- Eseményt `addEventListener` figyeljen. Üzenetet az oldalra írj, ne `alert` ablakba.
- A böngésző konzolján ne legyen hibaüzenet.
- 100 gramm 20 °C-os vízben legfeljebb 36 gramm konyhasó oldódik fel. A 36 a kódban egyszer szerepeljen, beszédes nevű állandóban!

## Feladatok

### Előkészítés

| # | feladat |
|---|---|
| 1. | Csatold a `script.js` fájlt az `index.html` végén, a `body` lezárása előtt! |
| 2. | Írj `massPercent` nevű függvényt, amely az oldott anyag és az oldószer tömegéből megadja a tömegszázalékot! A képlet az oldalon van. |
| 3. | Írj `update` nevű függvényt! Fusson le az oldal betöltésekor, és minden alkalommal, amikor bármelyik mező értéke változik, már gépelés közben is! |

### Hibás vagy hiányzó adat

| # | feladat |
|---|---|
| 4. | Ha valamelyik mező üres, az üzenet ez legyen: „Írd be a só és a víz tömegét!” |
| 5. | Ha a só tömege negatív, vagy a vízé nem pozitív, `warning` osztállyal ez jelenjen meg: „A víz tömege legyen pozitív, a sóé ne legyen negatív!” |
| 6. | Mindkét esetben az eredmény helyén kérdőjel áll, a jelző pedig nullán. |

### Számítás

| # | feladat |
|---|---|
| 7. | Számold ki, legfeljebb mennyi só oldódik fel a megadott vízben! A tömegszázalékba csak a feloldott só számít bele. |
| 8. | Az eredmény legfeljebb egy tizedesjeggyel, tizedesvesszővel jelenjen meg! |
| 9. | Ha még fér bele só: „Telítetlen oldat, még 26 g só oldódna fel benne.” |
| 10. | Ha pont annyi a só, amennyi feloldódik: „Telített oldat.” |
| 11. | Ha több: `warning` osztállyal „Telített oldat, 4 g só a pohár alján maradt.” |
| 12. | A jelző azt mutassa, hogy a só a feloldható mennyiség hányad része! Telített oldatnál tele van. |
| 13. | A `warning` osztály csak a neki szánt üzeneteknél legyen az elemen! |

## Segítség

- Gépelés közben az `input` esemény jelez, a `change` csak akkor, amikor elhagyod a mezőt.
- A tizedesvesszőt és a kerekítést egyszerre megoldja: `number.toLocaleString("hu-HU", { maximumFractionDigits: 1 })`.
- Két szám közül a kisebbet a `Math.min` adja meg.

## Minta

Az oldal 40 gramm sóval és 100 gramm vízzel:

![A kész oldal: 26,5 tömegszázalék, telített oldat, 4 gramm só a pohár alján maradt, a jelző tele van](images/preview.png)

## Ellenőrizd

| só | víz | eredmény | üzenet |
|---|---|---|---|
| üres | 100 | ? | Írd be a só és a víz tömegét! |
| 10 | 0 | ? | A víz tömege legyen pozitív, a sóé ne legyen negatív! |
| 0 | 100 | 0 | Telítetlen oldat, még 36 g só oldódna fel benne. |
| 10 | 100 | 9,1 | Telítetlen oldat, még 26 g só oldódna fel benne. |
| 36 | 100 | 26,5 | Telített oldat. |
| 40 | 100 | 26,5 | Telített oldat, 4 g só a pohár alján maradt. |
| 100 | 250 | 26,5 | Telített oldat, 10 g só a pohár alján maradt. |

## Forrás

> A 2019. októberi emelt szintű informatika ismeretek érettségi 4. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_emelt/e_infoism_19okt_fl.pdf). A szöveget újraírtuk, a hangsúlyt a JavaScriptre tettük; az oldhatóság és a telítettség jelzése új. A képek az eredeti forráscsomagból valók.
