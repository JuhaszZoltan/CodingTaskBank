# Kettlebell

**Vizsgaszintű feladat: otthoni edzést népszerűsítő oldal kerek képekkel, árkártyákkal, formázott árakkal és véletlen gyakorlattal.** Ajánlott idő: 90 perc.

Egyetlen gömbsúlyzóval az egész test megmozgatható, két négyzetméteren. Egy edzőterem ezt szeretné megmutatni az oldalán. A váz kész, a képek, az árak és a gyakorlatsorsoló rád várnak.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a színes háttérrészek és a pipás felsorolás; még nincs csatolva |
| [`data.js`](data.js) | az árak és a gyakorlatok neve; még nincs csatolva |
| [`textbook.txt`](textbook.txt) | a hiányzó harmadik kártya szövege |
| [`beach.jpg`](images/beach.jpg), [`weights.svg`](images/weights.svg), [`home.jpg`](images/home.jpg) | az oldal képei |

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
| 1. | Adj az oldalnak leírást és kulcsszavakat a keresőknek (`meta`, `description` és `keywords`)! A szöveget te találod ki, legyen köze az oldalhoz. |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! Amíg ez nincs meg, a fejléc fehér szövege nem látszik. |
| 3. | Az oldal betűtípusa Arial, a `h1`, `h2` és `h3` címsorok betűvastagsága 800 legyen! |
| 4. | A „Menüpontok” szöveg helyére háromelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Mi is ez?, Vásárlás, Gyakorlatot kérek!. A linkek ugorjanak az oldal megfelelő részéhez! |
| 5. | Ha az egér egy menüpont fölött van, a szövege `#ff9d5c` színű legyen! |

### Képek és kártyák

| # | feladat |
|---|---|
| 6. | A három megjegyzés helyére tedd be az ott megnevezett képet! Legyenek rugalmasak, kerekek, és kapjanak értelmes helyettesítő szöveget. |
| 7. | A `textbook.txt` alapján készítsd el a harmadik kártyát! Az ár elemének a fájlban megadott azonosítót add. |
| 8. | A kártyák `md` mérettől hármasával, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript: árak

| # | feladat |
|---|---|
| 9. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 10. | Töltsd be az árakat a `prices` objektumból: a `bell-price`, a `plan-price` és a `book-price` elembe a kettlebell kilónkénti ára, az edzőterv és a könyv ára kerüljön, ezres tagolással és „Ft”-tal, például „24 000 Ft”! |
| 11. | A `gym-discount` elembe a kedvezmény kerüljön, a kísérőszövegével: „20%-os kedvezmény a terembelépő árából”. |

### JavaScript: gyakorlat

| # | feladat |
|---|---|
| 12. | Az `exercise-button` gombra kattintva az `exercise` elemben véletlen feladat jelenjen meg, ilyen formában: „12 darab szélmalom”. Az ismétlésszám 1 és 30 közötti egész, a gyakorlat az `exercises` tömb egyik eleme. |
| 13. | Újabb kattintásra új feladat jöjjön, és ugyanaz a gyakorlat egymás után kétszer ne fordulhasson elő! |

## Segítség

- Kerek kép: `rounded-circle`. Rugalmas: `img-fluid`.
- Az ezres tagolás: `price.toLocaleString("hu-HU", { useGrouping: "always" })`. A `useGrouping` nélkül a magyar formátum a négyjegyű számokat nem tagolja.
- Véletlen index: `Math.floor(Math.random() * exercises.length)`.
- Az ismétlést úgy a legkönnyebb elkerülni, ha az előző gyakorlat nélküli tömbből sorsolsz.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: piros fejléc, váltakozva bal és jobb oldalon a három kerek kép, alattuk három árkártya](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a képek és a szövegek egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | 1 200 Ft, 24 000 Ft, 4 550 Ft, és a 20%-os kedvezmény mondata |
| a kedvezményt 35-re írod a `data.js`-ben | „35%-os kedvezmény a terembelépő árából” |
| húszszor kattintasz a gombra | mindig 1 és 30 közötti szám, és soha nem ugyanaz a gyakorlat jön egymás után |

## Forrás

> A 2021. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_emelt/e_infoism_21maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A két fénykép az eredeti forráscsomagból való, a harmadik képet mi rajzoltuk.
