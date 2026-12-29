# Fejlesztőközpont

**Vizsgaszintű feladat: gyerekfoglalkozásokat bemutató oldal háttérképes fejléccel, két töréspontos ráccsal, felépített listával és űrlapellenőrzéssel.** Ajánlott idő: 90 perc.

A Lépésről Lépésre Fejlesztőközpontban játszva fejlődnek a gyerekek. Az akcióban részt vevő tanfolyamok hónapról hónapra változnak, ezért az oldal az adatokat fájlból olvassa. Fejezd be az oldalt!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a gombok színe és a fejléc szövegdoboza; még nincs csatolva |
| [`data.js`](data.js) | az aktuális akció; még nincs csatolva |
| [`digital-skills.txt`](digital-skills.txt) | a hiányzó hatodik kártya szövege |
| [`blocks.jpg`](images/blocks.jpg), [`early.jpg`](images/early.jpg), [`movement.jpg`](images/movement.jpg), [`special-education.jpg`](images/special-education.jpg), [`communication.jpg`](images/communication.jpg), [`dexterity.jpg`](images/dexterity.jpg), [`digital.jpg`](images/digital.jpg) | az oldal képei |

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
| 1. | A böngészőfülön a „Fejlesztőközpont” cím jelenjen meg! |
| 2. | Vegyél fel három `meta` elemet! Leírás (`description`): „Lépésről Lépésre Fejlesztőközpont”; kulcsszavak (`keywords`): „fejlesztés, gyermek”; szerző (`author`): „Lépésről Lépésre Fejlesztőközpont”. |
| 3. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 4. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Rólunk, Szolgáltatások, Hírlevél, Akció. A linkek ugorjanak az oldal megfelelő részéhez! |

### Megjelenés

| # | feladat |
|---|---|
| 5. | A fejléc (`hero`) 500 képpont magas legyen, és a `blocks.jpg` töltse ki: középre igazítva, torzítás nélkül! |
| 6. | A kártyák gombjainak háttérszínét keresd meg a böngésző fejlesztői eszközével, és legyen ez a `services` és a `deal` azonosítójú rész háttérszíne is! |
| 7. | A `digital-skills.txt` alapján készítsd el a hatodik kártyát! |
| 8. | A kártyák `lg` mérettől hármasával, `md` méretnél kettesével, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript: akció

| # | feladat |
|---|---|
| 9. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 10. | A `deal-percent` elembe a kedvezmény mértéke kerüljön! |
| 11. | A `deal-courses` listába a tömb minden tanfolyamához készíts egy-egy listaelemet! Működjön akkor is, ha a tömbben egy vagy öt tanfolyam van. |

### JavaScript: hírlevél

| # | feladat |
|---|---|
| 12. | Írj mindkét mező alá egy-egy hibaüzenetet `invalid-feedback` osztállyal: „Kérjük, adjon meg egy érvényes e-mail-címet!” és „Kérjük, fogadja el az adatkezelési szabályzatot!” |
| 13. | Beküldéskor az oldal ne töltődjön újra! Ellenőrizd az űrlapot a böngésző beépített ellenőrzésével (`checkValidity`)! Ha hibás, kapja meg a `was-validated` osztályt: ettől jelennek meg a hibaüzenetek. |
| 14. | Ha jó, látszódjon a `newsletter-message` üzenet, ürüljön ki az űrlap, és a `was-validated` osztály kerüljön le róla! Újabb hibás beküldéskor a köszönet tűnjön el. |

## Segítség

- Listaelem JavaScriptből: `document.createElement("li")`, majd a szövege a `textContent`-be. Az elkészült elemeket a `replaceChildren` teszi a listába.
- A `required` és a `type="email"` már a mezőkön van, a `checkValidity` ezek alapján dönt.
- A `novalidate` az űrlapon azért kell, hogy a böngésző a saját buborékja helyett a te üzeneteidet hagyja megjelenni.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: építőkockás fejléckép, sárga háttér előtt hat kártya, alatta a hírlevél űrlapja és az akció](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a hat kártya egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | 10% kedvezmény, három tanfolyam a listában |
| üresen küldöd be a hírlevelet | mindkét hibaüzenet látszik |
| az `anna@` címet írod be, és bepipálod a négyzetet | csak az e-mail hibaüzenete marad |
| jó címmel küldöd be | köszönet, üres űrlap, egyik mező sem piros |
| 767, 768 és 992 képpont széles ablak | egy, kettő, illetve három kártya egy sorban |

## Forrás

> A 2023. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_emelt/e_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók.
