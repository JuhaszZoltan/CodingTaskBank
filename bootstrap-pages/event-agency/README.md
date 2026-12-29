# Rendezvényszervező

**Haladó feladat: rendezvényszervező oldala mezőnkénti hibaüzenetekkel, gépelés közbeni ellenőrzéssel és felugró visszaigazolással.** Ajánlott idő: 100 perc.

A Mozaik céges rendezvényeket szervez, a sárkányhajózástól a szabadulószobáig. Az ajánlatkérő űrlapjukon eddig mindenki elakadt, mert nem derült ki, mi a hiba. Csinálj olyat, amelyik pontosan megmondja!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a gombok színe és a fejléc szövegdoboza; még nincs csatolva |
| [`data.js`](data.js) | az akció feltételei és az űrlap hibaüzenetei; még nincs csatolva |
| [`online-events.txt`](online-events.txt) | a hiányzó kártya szövege |
| [`puzzle.jpg`](images/puzzle.jpg), [`outdoor.jpg`](images/outdoor.jpg), [`rowing.jpg`](images/rowing.jpg), [`indoor.jpg`](images/indoor.jpg), [`escape-room.jpg`](images/escape-room.jpg), [`online.jpg`](images/online.jpg), [`training.jpg`](images/training.jpg) | az oldal képei |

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
| 1. | A böngészőfülön a „Mozaik Rendezvényszervezés” cím jelenjen meg! |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Rólunk, Szolgáltatások, Ajánlatkérés, Akció. A linkek ugorjanak az oldal megfelelő részéhez! |

### Megjelenés

| # | feladat |
|---|---|
| 4. | A fejléc (`hero`) 540 képpont magas legyen, a háttere a `puzzle.jpg`: középre igazítva, eredeti méretben, ismétlődés nélkül! |
| 5. | Széles ablakban a kép két oldalán üres sáv marad. A színe legyen ugyanaz, mint a kártyák gombjaié; ezt a böngésző fejlesztői eszközével keresd meg! |
| 6. | A `services` és a `deal` azonosítójú rész háttérszíne `#c2eefb` legyen! |
| 7. | Az `online-events.txt` alapján készíts új kártyát, a „Szabadulószoba” és a „Tréningek és workshopok” közé! |
| 8. | A kártyák `lg` mérettől hármasával, `md` méretnél kettesével, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript: akció

| # | feladat |
|---|---|
| 9. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 10. | Az akció szövegében három elemnek `data-deal` attribútuma van. Mindegyikbe a `deal` objektum ugyanilyen nevű értéke kerüljön! Egyetlen ciklust írj, ne három külön utasítást. |

### JavaScript: űrlap

| # | feladat |
|---|---|
| 11. | Minden kötelező mező alatti `invalid-feedback` elembe írd be a mezőhöz tartozó üzenetet az `errorMessages` objektumból! A kulcs a mező azonosítója. |
| 12. | Beküldéskor az oldal ne töltődjön újra! A hibás kötelező mezők kapják meg az `is-invalid` osztályt, ettől az üzenetük is megjelenik. A csak szóközből álló szöveg is hibás. A kurzor az első hibás mezőre kerüljön! |
| 13. | Ha egy mező már piros, gépelés közben is ellenőrizd, és amint jó, tűnjön el a hibajelzése! Amelyik mezőt a beküldés még nem jelölte meg, az gépelés közben ne váljon pirossá. |
| 14. | Ha minden jó, nyíljon meg a `thanks-modal` felugró ablak! A `thanks-text` elemben ez álljon, a beírt adatokkal: „Kiss Piroska, az ajánlatunkat hamarosan elküldjük erre a címre: piroska@example.com”. Az űrlap ürüljön ki. |

## Segítség

- A `data-deal` attribútum JavaScriptben: `element.dataset.deal`. Az objektum mezője változóból: `deal[key]`.
- A kötelező mezők: `offerForm.querySelectorAll("[required]")`.
- Írj külön függvényt, amely egy mezőről megmondja, jó-e, és egy másikat, amely ez alapján beállítja az osztályát! Mindkét eseménynél ezeket használd.
- A jelölőnégyzetre is működik a `checkValidity`.
- Felugró ablak JavaScriptből: `new bootstrap.Modal("#thanks-modal")`, majd `show()`.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: kirakós fejléckép, világoskék háttér előtt hat kártya, ajánlatkérő űrlap és az akció](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a hat kártya egymás alatt](images/preview-narrow.png)

Az űrlap, miután üresen küldték be, és utána beírták a nevet:

![Az űrlap: a név rendben, a telefonszám, az e-mail-cím és a jelölőnégyzet alatt piros hibaüzenet](images/preview-form.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | 10% kedvezmény, 2 nap, 100 fő |
| üresen küldöd be az űrlapot | négy hibaüzenet, a kurzor a névben; az „Egyéb információk” nem piros |
| beírod a nevet | a név hibája az első betűnél eltűnik, a többi marad |
| az e-mail-címet betűnként írod be | a hibája akkor tűnik el, amikor már érvényes |
| mindent kijavítasz, és beküldöd | felugró ablak a névvel és a címmel, üres űrlap |

## Forrás

> A 2024. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_emelt/e_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók, a feladatlap szerint a [Pixabay](https://pixabay.com/) oldaláról.
