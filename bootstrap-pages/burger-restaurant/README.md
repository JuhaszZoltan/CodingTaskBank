# Hamburgerező

**Haladó feladat: étterem oldala adatokból felépített, szűrhető étlappal és asztalfoglalással, amely az időpontot is ellenőrzi.** Ajánlott idő: 120 perc.

A Boston Burger étlapja gyakran változik, ezért az ételek nem a HTML-ben, hanem egy adatfájlban vannak. A te programod készít belőlük kártyát, szűri őket, és fogadja az asztalfoglalást is.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a fejléc, a gombok és az ételképek; még nincs csatolva |
| [`data.js`](data.js) | az étlap: név, kategória, leírás, ár és kép; még nincs csatolva |
| [`meat-pizza.txt`](meat-pizza.txt) | az étlapról hiányzó pizza adatai |
| [`icon.svg`](images/icon.svg), [`hero.jpg`](images/hero.jpg), [`thursday-burger.jpg`](images/thursday-burger.jpg), [`friday-pizza.jpg`](images/friday-pizza.jpg), [`burger-layers.png`](images/burger-layers.png), [`boston-pizza.png`](images/boston-pizza.png), [`boston-burger.png`](images/boston-burger.png), [`meat-pizza.png`](images/meat-pizza.png), [`brooklyn-pasta.png`](images/brooklyn-pasta.png), [`fries.png`](images/fries.png), [`veggie-pizza.png`](images/veggie-pizza.png), [`chicken-burger.png`](images/chicken-burger.png), [`tuna-burger.png`](images/tuna-burger.png), [`bolognese.png`](images/bolognese.png) | az oldal képei |

## Követelmények

- A kapott `index.html` és `style.css` fájlt bővítsd. A saját szabályaid a stíluslap végére, a JavaScript egy új `script.js` fájlba kerüljön.
- A Bootstrap 5.3 a hivatalos CDN-ről már csatolva van. Amire van Bootstrap-osztály, azt azzal oldd meg. jQuery nem kell.
- Kiszolgáló sem kell: az oldal az `index.html` megnyitásával fut. Az adatok a `data.js` fájlban vannak, a fájl változói a `script.js`-ben is elérhetők, ha előbb csatolod.
- Eseményt `addEventListener` figyeljen. Üzenetet az oldalra írj, ne `alert` ablakba.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is legyen üres.

## Feladatok

### Alapok

| # | feladat |
|---|---|
| 1. | A böngészőfülön az `icon.svg` ikon jelenjen meg! A típusa `image/svg+xml`. |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | Az oldal betűtípusa Trebuchet MS legyen, `sans-serif` tartalékkal! A `h1` és a `h2` címsorok és a `h1` osztályú diaszövegek Georgia betűvel, `serif` tartalékkal jelenjenek meg. |
| 4. | A „Menüpontok” szöveg helyére ötelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv közepére igazítva: Kezdőlap, Ajánlataink, Étlap, Rólunk, Asztalfoglalás. A linkek ugorjanak az oldal megfelelő részéhez! A Kezdőlap az oldal tetejére vigyen! |

### Megjelenés

| # | feladat |
|---|---|
| 5. | A menüsáv „Foglalás” gombjának (`btn-nav`) háttérszínét keresd meg a böngésző fejlesztői eszközével, és állítsd be ugyanezt a `btn-order` osztályú gomboknak! |
| 6. | A két ajánlat `md` mérettől egymás mellett, kisebb kijelzőn egymás alatt álljon, térközzel! |

### JavaScript: étlap

| # | feladat |
|---|---|
| 7. | A `data.js` fájlban vedd fel a `menuItems` tömbbe a `meat-pizza.txt` pizzáját, a Boston Burger után! |
| 8. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 9. | A tömb minden eleméből készíts kártyát a `menu-items` elembe! A kártya mintája az `index.html` `template` elemében van. A kép helyettesítő szövege az étel neve legyen. |
| 10. | Az ár ezres tagolással és „Ft”-tal jelenjen meg, például „3 990 Ft”! |
| 11. | A szűrőgombokra kattintva csak a gomb kategóriájába tartozó ételek látszódjanak, a „Mind” gombra az összes! A gomb `data-category` attribútuma és az ételek `category` mezője tartozik össze. |
| 12. | Mindig a legutóbb választott szűrő gombja legyen sötét (`btn-dark`), a többi körvonalas (`btn-outline-dark`)! |

### JavaScript: foglalás

| # | feladat |
|---|---|
| 13. | Beküldéskor az oldal ne töltődjön újra! Ha bármelyik mező üres, a `booking-message` elemben, `alert-danger` osztállyal ez álljon: „Kérlek, minden mezőt tölts ki!” |
| 14. | Múltbeli időpontnál ez legyen a hibaüzenet: „Ez az időpont már elmúlt.” Ha az időpont nem 10:00 és 19:00 közé esik, akkor ez: „10 és 19 óra közötti időpontot válassz!” A két határ még jó. |
| 15. | Ha minden rendben, `alert-success` osztállyal jelenjen meg a visszaigazolás a névvel, a kiírt időponttal és a létszámmal: „Anna, a foglalásodat rögzítettük: 2030. május 17. 18:30, 4 fő.” Az űrlap ürüljön ki. |

## Segítség

- A `template` tartalma nem jelenik meg az oldalon. Másolat belőle: `template.content.cloneNode(true)`; ebben a `querySelector` ugyanúgy keres, mint az oldalon.
- Írj `createCard(item)` függvényt, amely egy ételből kártyát ad vissza, és `showMenu(category)` függvényt, amely szűr és kiír! Az oldal megnyitásakor a `showMenu("all")` fut.
- A `menuContainer.replaceChildren(...cards)` egyszerre törli a régi és teszi be az új kártyákat.
- Az ezres tagolás: `price.toLocaleString("hu-HU", { useGrouping: "always" })`.
- A mező értékéből dátum: `new Date(timeInput.value)`. Két dátum `<` jellel összehasonlítható.
- Az időpont kiírása: `time.toLocaleString("hu-HU", { dateStyle: "long", timeStyle: "short" })`.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: sötét fejléc hamburgerrel, két ajánlat, három oszlopban kilenc étel, alattuk a Rólunk rész és az asztalfoglalás](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: az ételek kártyái egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | kilenc kártya, a „Mind” gomb sötét |
| a szűrőkre kattintasz | hamburger és pizza: 3, tészta: 2, köret: 1 kártya |
| egy új ételt írsz a `data.js`-be | magától megjelenik, és a szűrő is jól kezeli |
| tegnapi időpontra foglalsz | „Ez az időpont már elmúlt.” |
| holnap 19:00-ra, majd 19:01-re foglalsz | az első jó, a második nem |

## Forrás

> A 2023. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_emelt/e_infoism_23okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók. Az étlapot egyszerűsítettük, az árakat forintban adtuk meg, az ikont mi rajzoltuk.
