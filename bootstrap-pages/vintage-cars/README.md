# Oldtimer

**Vizsgaszintű feladat: egy autókölcsönző félkész oldala diasorral, kártyákkal, adatfájlból kiírt listával és ellenőrzött űrlappal.** Ajánlott idő: 90 perc.

Egy veteránautó-kölcsönző oldalát félbehagyta az előző fejlesztő: nincs menüje, hiányoznak a dia képei, az árak ötféleképpen vannak írva, és a véleményeket senki nem kapja meg. Fejezd be!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: térközök, a fejléc helye; még nincs csatolva |
| [`data.js`](data.js) | a kölcsönző autói és az, hogy most elérhetők-e; még nincs csatolva |
| [`mustang.txt`](mustang.txt) | a hiányzó hatodik kártya szövege |
| [`moskvich-wide.svg`](images/moskvich-wide.svg), [`lada-wide.svg`](images/lada-wide.svg), [`polski-fiat-wide.svg`](images/polski-fiat-wide.svg), [`trabant.svg`](images/trabant.svg), [`moskvich.svg`](images/moskvich.svg), [`delorean.svg`](images/delorean.svg), [`cadillac.svg`](images/cadillac.svg), [`ferrari.svg`](images/ferrari.svg), [`mustang.svg`](images/mustang.svg) | az oldal képei |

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
| 1. | A böngészőfülön az „Oldtimer autókölcsönző” cím jelenjen meg! |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | Az egész oldal betűtípusa `sans-serif` legyen! |
| 4. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Rólunk, Kínálat, Hírlevél, Kapcsolat. A linkek ugorjanak az oldal megfelelő részéhez! |

### Diasor

| # | feladat |
|---|---|
| 5. | A három dia képe sorrendben a `moskvich-wide.svg`, a `lada-wide.svg` és a `polski-fiat-wide.svg`. Töltsék ki a dia szélességét, és kapjanak értelmes helyettesítő szöveget! |
| 6. | Az egyik dián két nagybetűs sor van egymás alatt. A második legyen sima bekezdés, mint a többi dián! |
| 7. | A diák szövegdobozának (`carousel-caption`) háttérszíne `#1714149c` legyen! |
| 8. | A böngésző fejlesztői eszközével nézd meg, milyen betűvastagságúak a menü linkjei, és állíts be náluk 200-zal nagyobbat! |

### Kínálat

| # | feladat |
|---|---|
| 9. | Az öt autó ára egységesen így jelenjen meg: „Ár: 2 500 Ft / óra”. A Moszkvics dollárban megadott ára helyett 3 000 Ft, a Cadillacnél 15 000 Ft óradíj álljon! |
| 10. | A `mustang.txt` alapján készítsd el a hatodik autó kártyáját, a többi után! |
| 11. | A kártyák rácsban álljanak: `md` mérettől hármasával, kisebb kijelzőn egymás alatt, mindig térközzel. Egy soron belül egyforma magasak legyenek! |

### JavaScript

| # | feladat |
|---|---|
| 12. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 13. | A `fleet` tömbből válogasd ki a most nem elérhető autókat, és írd a nevüket vesszővel elválasztva az `unavailable-list` azonosítójú elembe! |
| 14. | Ha minden autó elérhető, ez álljon ott: „Jelenleg minden autónk elérhető.” |
| 15. | A vélemény beküldésekor az oldal ne töltődjön újra! Üres vagy csak szóközt tartalmazó szövegnél a mező kapja meg az `is-invalid` osztályt; ettől az űrlapba írt hibaüzenet is megjelenik. |
| 16. | Kitöltött mezőnél a hibajelzés tűnjön el, a `review-message` elemben jelenjen meg a „Köszönjük, a véleménye fontos számunkra!” szöveg, és ürüljön ki az űrlap! |

## Segítség

- A dia képéhez a Bootstrap leírása a `d-block w-100` osztályokat ajánlja.
- A rácshoz elég a sorra tett `row-cols-…` és `g-…` osztály, a kártyák köré pedig a `col`.
- A `filter`, a `map` és a `join` egymás után írható.
- Az üzenet elemén most a `d-none` osztály van.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: diasor, alatta két sorban hat autó kártyája, majd a hírlevél és a vélemény űrlapja](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a hat kártya egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | a nem elérhető autók: „Moszkvics 408, Ferrari 348” |
| a `data.js`-ben mindkettőt `true`-ra írod | „Jelenleg minden autónk elérhető.” |
| három szóközt küldesz be véleménynek | piros keret, hibaüzenet, nincs köszönet |
| utána valódi véleményt küldesz | a hibajelzés eltűnik, a mező kiürül, megjelenik a köszönet |
| 767 és 768 képpont széles ablak | egy, illetve három kártya egy sorban |

## Forrás

> A 2020. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_emelt/e_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. Az autókat mi rajzoltuk.
