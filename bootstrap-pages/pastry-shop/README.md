# Cukrászda

**Vizsgaszintű feladat: cukrászda oldala két töréspontos rácsban álló termékekkel, üzenetküldő űrlappal és szerencsesüti-sorsolóval.** Ajánlott idő: 90 perc.

Az Édes Mosoly Cukrászdában gluténmentes, vegán és hagyományos sütemény is van, meg egy különleges szolgáltatás: szerencsesüti süti nélkül. A félkész oldalukból neked kell olyat csinálni, amitől a látogató megéhezik.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a menüsáv és a gombok színe; még nincs csatolva |
| [`savoury.txt`](savoury.txt) | a hiányzó termékkártya szövege |
| [`fortunes.txt`](fortunes.txt) | a szerencsesüti üzenetei, soronként egy |
| [`muffins.jpg`](images/muffins.jpg), [`bites.jpg`](images/bites.jpg), [`pancakes.jpg`](images/pancakes.jpg), [`cookies.jpg`](images/cookies.jpg), [`cream-cup.jpg`](images/cream-cup.jpg), [`cake.jpg`](images/cake.jpg), [`savoury.jpg`](images/savoury.jpg), [`ice-cream.jpg`](images/ice-cream.jpg), [`smoothies.jpg`](images/smoothies.jpg) | az oldal képei |

## Követelmények

- A kapott `index.html` és `style.css` fájlt bővítsd. A saját szabályaid a stíluslap végére, a JavaScript egy új `script.js` fájlba kerüljön.
- A Bootstrap 5.3 a hivatalos CDN-ről már csatolva van. Amire van Bootstrap-osztály, azt azzal oldd meg. jQuery nem kell.
- Kiszolgáló sem kell: az oldal az `index.html` megnyitásával fut. Az űrlapot az oldal maga ellenőrzi.
- Eseményt `addEventListener` figyeljen. Üzenetet az oldalra írj, ne `alert` ablakba.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is legyen üres.

## Feladatok

### Alapok

| # | feladat |
|---|---|
| 1. | A böngészőfülön az „Édes Mosoly Cukrászda” cím jelenjen meg! |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Rólunk, Termékeink, Üzenetküldés, Szerencsesüti. A linkek ugorjanak az oldal megfelelő részéhez! |

### Megjelenés

| # | feladat |
|---|---|
| 4. | A fejléc (`hero`) 450 képpont magas legyen, és a `muffins.jpg` töltse ki: középre igazítva, torzítás nélkül! |
| 5. | A menüsáv háttérszínét keresd meg a böngésző fejlesztői eszközével, és legyen ez a `brand-text` osztály betűszíne! |
| 6. | A `products` és a `fortune` azonosítójú rész háttérszíne `#f7e1ae` legyen! |

### Termékek

| # | feladat |
|---|---|
| 7. | A `savoury.txt` alapján készíts új kártyát, a „Torták” és a „Fagylaltok, kelyhek” közé! |
| 8. | A kártyák `lg` mérettől hármasával, `md` méretnél kettesével, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript: űrlap

| # | feladat |
|---|---|
| 9. | Az oldal végén csatold az új `script.js` fájlt! |
| 10. | Az üzenet küldésekor az oldal ne töltődjön újra! Ha bármelyik mező üres, vagy csak szóköz van benne, a `contact-message` elemben piros betűvel (`text-danger`) ez álljon: „Kérjük, minden mezőt töltsön ki!” |
| 11. | Ha minden mező ki van töltve, zöld betűvel (`text-success`) ez jelenjen meg: „Köszönjük! A munkatársunk hamarosan keresni fogja Önt.”, és ürüljön ki az űrlap! |

### JavaScript: szerencsesüti

| # | feladat |
|---|---|
| 12. | A `fortunes.txt` üzeneteiből készíts `fortunes` nevű tömböt a `script.js`-ben! A fájlt nem a programnak kell beolvasnia, a szövegét másold be. |
| 13. | Írj `showFortune` nevű függvényt! Írjon ki egy véletlenül választott üzenetet a `fortune-text` elembe. |
| 14. | A függvényt a `fortune-button` gomb kattintása indítsa el! |

## Segítség

- Két töréspont egy soron: `row-cols-1 row-cols-md-2 row-cols-lg-3`.
- Az űrlap mezőit egyszerre is lekérheted: `contactForm.querySelectorAll("input, textarea")`. A tömbbé alakítás után használható rajta a `some`.
- Véletlen index: `Math.floor(Math.random() * fortunes.length)`.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: muffinos fejléckép, három oszlopban nyolc termékkártya, alul az űrlap és a szerencsesüti](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a nyolc kártya egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| ablakszélesség | kártya egy sorban |
|---|---|
| 767 képpont | 1 |
| 768 képpont | 2 |
| 991 képpont | 2 |
| 992 képpont | 3 |

| mit csinálsz | mi történjen |
|---|---|
| három mezőt kitöltesz, a negyediket üresen hagyod | piros üzenet, a beírt szöveg megmarad |
| a negyediket is kitöltöd | zöld üzenet, az űrlap kiürül |
| sokszor kattintasz a gombra | többféle üzenet jelenik meg (kétszer egymás után ugyanaz is jöhet), de soha nem `undefined` |

## Forrás

> A 2024. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_emelt/e_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók, a feladatlap szerint a [Pixabay](https://pixabay.com/) oldaláról. A szerencsesüti üzeneteit mi írtuk.
