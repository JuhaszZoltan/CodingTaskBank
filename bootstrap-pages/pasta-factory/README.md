# Tésztaüzem

**Vizsgaszintű feladat: egy kézműves tésztaüzem oldala nagy fejlécképpel, termékkártyákkal, kiszámolt heti akcióval és nyereményjátékkal.** Ajánlott idő: 90 perc.

A Lávakövi Tésztaüzemben az ötödik nemzedék is kézzel készíti a tésztát, a weboldalukat viszont rád bízták. A szövegek és a termékképek megvannak, neked kell belőlük kész oldalt csinálni.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a színek, a gombok és a fejléc szövegdoboza; még nincs csatolva |
| [`data.js`](data.js) | a hét akciós tésztája; még nincs csatolva |
| [`ribbon-noodles.txt`](ribbon-noodles.txt) | a hiányzó hatodik termék adatai |
| [`webshop.html`](webshop.html) | a webshop átmeneti oldala, ezen nem kell változtatnod |
| [`header.jpg`](images/header.jpg), [`spaghetti-plate.jpg`](images/spaghetti-plate.jpg), [`vermicelli.svg`](images/vermicelli.svg), [`tarhonya.svg`](images/tarhonya.svg), [`wide-noodles.svg`](images/wide-noodles.svg), [`spaghetti.svg`](images/spaghetti.svg), [`penne.svg`](images/penne.svg), [`fettuccine.svg`](images/fettuccine.svg) | az oldal képei |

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
| 1. | A böngészőfülön a „Lávakövi Tésztaüzem” cím jelenjen meg! |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | Az oldal betűtípusa Verdana legyen, a címsoroké (`h1`, `h2`, `h3`) Georgia! Tartalék betűtípust is adj meg. |
| 4. | A „Menüpontok” szöveg helyére hatelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Történetünk, Kínálatunkból, Heti akció, Nyereményjáték, Kapcsolat, Webshop. A linkek ugorjanak az oldal megfelelő részéhez! A Webshop a `webshop.html` oldalt nyissa meg, új lapon. |

### Megjelenés

| # | feladat |
|---|---|
| 5. | A fejléc (`hero`) 500 képpont magas legyen, és a `header.jpg` kép töltse ki: középre igazítva, torzítás nélkül! |
| 6. | A menüsáv háttérszínét keresd meg a böngésző fejlesztői eszközével, és állítsd be ugyanezt a `h2` címsorok betűszínének! |
| 7. | A „Történetünk” részben az üres `figure` elembe a `spaghetti-plate.jpg` kép kerüljön, értelmes helyettesítő szöveggel, `figure-img` és `rounded` osztállyal, `pasta-photo` azonosítóval! |
| 8. | A `pasta-photo` kép legfeljebb a szülőeleme szélességének 95%-a legyen! |
| 9. | A heti akció doboza (`deal`) kapjon `#d6c5c5` háttérszínt, 15 képpont belső margót és 700-as betűvastagságot! |

### Kínálat

| # | feladat |
|---|---|
| 10. | A `ribbon-noodles.txt` alapján készítsd el a hatodik termék kártyáját! |
| 11. | A kártyák `md` mérettől hármasával, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript

| # | feladat |
|---|---|
| 12. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 13. | A `weeklyDeal` objektumból töltsd ki a heti akciót: a tészta neve a `deal-name`, az akciós ár a `deal-price` elembe kerüljön! |
| 14. | A `deal-saving` elembe azt írd, hány százalékkal olcsóbb a tészta a rendes áránál, egész számra kerekítve! |
| 15. | A nyereményjáték beküldésekor az oldal ne töltődjön újra! Ha bármelyik mező üres, a `quiz-message` elemben piros betűvel (`text-danger`) ez álljon: „Kérjük, mindkét mezőt töltse ki!” |
| 16. | Ha mindkettő ki van töltve, zöld betűvel (`text-success`) ez jelenjen meg: „Köszönjük, hogy részt vesz a játékunkban!”, és ürüljön ki az űrlap! |

## Segítség

- Torzítás nélkül, a teljes területet kitöltve: `background-size: cover`.
- A százalék a két ár különbségének és a rendes árnak a hányadosa.
- Hiba után sikeres beküldés jöhet: ilyenkor a piros osztályt le is kell venni. Segít a `classList.toggle` második paramétere.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: tésztás fejléckép, történet egy képpel, két sorban hat termékkártya, alul az akció és a játék](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a kép a történet alatt, a termékek egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | „8 tojásos aprócsiga, félkilós kiszerelésben”, 340 Ft, a megtakarítás 20% |
| az akciós árat 300-ra írod | a megtakarítás 29% |
| csak a választ írod be, és beküldöd | piros üzenet, a válasz megmarad |
| az e-mail-címet is megadod | zöld üzenet, mindkét mező kiürül |

## Forrás

> A 2020. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_emelt/e_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A két ételfotó és a termékek adatai az eredeti forráscsomagból valók. A termékeket mi rajzoltuk, a rendes árat is mi tettük hozzá.
