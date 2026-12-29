# Űrmozi

**Vizsgaszintű feladat: mozi oldala hibás műsortáblázattal, filmkártyákkal, hírlevéllel és görgetésre megjelenő gombbal.** Ajánlott idő: 90 perc.

A Nebula Moziban csak olyan film megy, amelyben szerepel a világűr. A heti műsoruk táblázata viszont szétesett, és egy filmkártyán még a helykitöltő szöveg áll. Hozd rendbe az oldalt!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a fejléc háttere és a jobb alsó gomb helye; még nincs csatolva |
| [`martian.txt`](martian.txt) | a második filmkártya adatai |
| [`nebula.jpg`](images/nebula.jpg), [`cinema.jpg`](images/cinema.jpg), [`new-hope.svg`](images/new-hope.svg), [`martian.svg`](images/martian.svg), [`odyssey.svg`](images/odyssey.svg), [`ticket.svg`](images/ticket.svg), [`icon.svg`](images/icon.svg) | az oldal képei |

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
| 1. | A böngészőfülön a „Nebula Mozi” cím jelenjen meg! |
| 2. | Vegyél fel három `meta` elemet! Leírás (`description`): „A Nebula Mozi hivatalos weboldala”; kulcsszavak (`keywords`): „mozi, világűr, sci-fi”; szerző (`author`): „Nebula Mozi”. |
| 3. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 4. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Bemutatkozás, Moziműsor, Filmajánló, Hírlevél. A linkek ugorjanak az oldal megfelelő részéhez! |

### Megjelenés

| # | feladat |
|---|---|
| 5. | A `nebula-bg` osztály háttérszíne `#810000` legyen! |
| 6. | A böngésző fejlesztői eszközével nézd meg, milyen betűvastagságú a fejlécben a „Filmek, sorozatok, előadások” szöveg, és állíts be nála 200-zal nagyobbat! Csak erre az egy elemre vonatkozzon. |

### Műsor és filmek

| # | feladat |
|---|---|
| 7. | A műsor táblázatában egy visszatérő hiba miatt nem jelennek meg a sorok. Keresd meg, és javítsd ki! A jó táblázatnak öt sora van. |
| 8. | A második filmkártya adatait cseréld le a `martian.txt` alapján! A címke az ott megadott osztályt kapja a mostani szürke helyett. |
| 9. | A filmkártyák `md` mérettől hármasával, kisebb kijelzőn egymás alatt álljanak, térközzel! |

### JavaScript: hírlevél

| # | feladat |
|---|---|
| 10. | Az oldal végén csatold az új `script.js` fájlt! |
| 11. | Beküldéskor az oldal ne töltődjön újra, és a `newsletter-message` elemben mindig egy üzenet jelenjen meg! Üres mezőnél: „Kérlek, add meg az e-mail-címedet!” Hibás címnél: „Ez nem érvényes e-mail-cím.” Ha nincs bepipálva a négyzet: „Kérlek, fogadd el az adatkezelési szabályzatot!” Ebben a sorrendben vizsgáld! |
| 12. | Ha minden rendben, ez jelenjen meg: „Köszönjük, hogy feliratkoztál!”, és ürüljön ki az űrlap, a jelölőnégyzet is! |

### JavaScript: vissza a tetejére

| # | feladat |
|---|---|
| 13. | A `back-to-top` gomb csak akkor látszódjon, ha a látogató legalább 100 képponttal lejjebb görgetett! Az oldal megnyitásakor se villanjon fel. |

## Segítség

- A táblázat hibáját a forráskódban keresd: a böngésző javítani próbál, ezért a fejlesztői eszközben mást látsz, mint ami a fájlban van.
- Az e-mail-címet a mező `checkValidity` metódusa ellenőrzi, a `type="email"` már be van állítva.
- A görgetés mértéke: `window.scrollY`, az esemény: `scroll`. Az elrejtéshez elég a `d-none` osztály.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: csillagködös fejléc, bemutatkozás, ötsoros műsortáblázat, három filmkártya, vörös hírlevéldoboz](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a táblázat vízszintesen görgethető, a filmkártyák egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| az üres űrlapot küldöd be | az e-mail-címet kéri |
| `anna` címmel | nem érvényes e-mail-cím |
| `anna@example.com` címmel, pipa nélkül | a szabályzat elfogadását kéri |
| pipával is | köszönet, üres mező, üres négyzet |
| 99, majd 100 képpontot görgetsz | a gomb nincs ott, majd megjelenik |

## Forrás

> A 2022. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_emelt/e_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A csillagköd képe: ESA/Hubble & NASA, Z. Levay, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), az [ESA/Hubble oldaláról](https://esahubble.org/images/potw2113a/). A moziterem fényképe az eredeti forráscsomagból való, a filmek képeit és az ikonokat mi rajzoltuk.
