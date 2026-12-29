# Parkolóház

**Haladó feladat: parkolóház oldala felugró ablakokkal, hibás HTML javításával, mezőnként jelzett űrlaphibákkal és futó parkolóórával.** Ajánlott idő: 100 perc.

A Zsák utcai Parkolóház oldalán a szolgáltatások felugró ablakban nyílnak meg, a láblécben pedig egy óra mutatja, mennyit fizetne a látogató, ha addig parkolna, amíg olvas. Legalábbis ez a terv: a többi a te dolgod.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a gombok, a menüsáv és az elválasztó vonal; még nincs csatolva |
| [`data.js`](data.js) | a parkolás percdíja; még nincs csatolva |
| [`mobile-app.txt`](mobile-app.txt) | a hiányzó harmadik felugró ablak szövege |
| [`icon.svg`](images/icon.svg), [`building.jpg`](images/building.jpg), [`garage.jpg`](images/garage.jpg), [`barrier.jpg`](images/barrier.jpg), [`app.jpg`](images/app.jpg), [`garage-inside.jpg`](images/garage-inside.jpg), [`gate.jpg`](images/gate.jpg), [`app-screen.jpg`](images/app-screen.jpg) | az oldal képei |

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
| 1. | A böngészőfülön a „Parkolóház” cím és az `icon.svg` ikon jelenjen meg! Az ikon típusa `image/svg+xml`. |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! |
| 3. | A „Menüpontok” szöveg helyére háromelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv jobbra igazítva: Szolgáltatások, Rólunk, Kapcsolat. A linkek ugorjanak az oldal megfelelő részéhez! |

### Megjelenés

| # | feladat |
|---|---|
| 4. | Az „Üzenet küldése” gomb háttérszínét keresd meg a böngésző fejlesztői eszközével! Érd el, hogy a `bg-primary` osztályú részek is ilyen színűek legyenek, a HTML módosítása nélkül. |
| 5. | A három szolgáltatás `md` mérettől egymás mellett, egyforma szélesen, kisebb kijelzőn egymás alatt álljon, térközzel! |
| 6. | A „Rólunk” rész három szövegéből az egyik kilóg a hasábok közül. Keresd meg az okát, és javítsd ki! |
| 7. | Az `about-title` címsor 42 képpontos betűvel, középre igazítva, 1 képpontos fehér, folytonos keretben, 10 képpont belső margóval jelenjen meg! |

### Felugró ablak

| # | feladat |
|---|---|
| 8. | A „Mobilalkalmazás” képre kattintva semmi nem történik. A másik kettő mintájára, a `mobile-app.txt` alapján készítsd el a hiányzó felugró ablakot! |

### JavaScript: űrlap

| # | feladat |
|---|---|
| 9. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 10. | Az üzenet küldésekor az oldal ne töltődjön újra! Az üres mezők és a hibás e-mail-cím kapják meg az `is-invalid` osztályt, a jók ne! Újabb próbálkozáskor a kijavított mezőről kerüljön le. |
| 11. | Hiba esetén a `contact-message` elemben, `alert-danger` osztállyal ez álljon: „Kérjük, minden mezőt töltsön ki, és ellenőrizze az e-mail-címet!”, a kurzor pedig az első hibás mezőbe kerüljön! |
| 12. | Ha minden jó, `alert-success` osztállyal ez jelenjen meg: „Köszönjük! A munkatársunk hamarosan keresni fogja Önt.”, és ürüljön ki az űrlap! |

### JavaScript: parkolóóra

| # | feladat |
|---|---|
| 13. | A `parking-time` elemben az oldal megnyitása óta eltelt idő álljon `perc:másodperc` formában, például „1:07”! Fél másodpercenként frissüljön. |
| 14. | A `parking-fee` elemben a fizetendő összeg álljon. Minden megkezdett percért a `data.js` percdíja jár, tehát a megnyitáskor már 15 Ft látszik. |
| 15. | Az időt ne a frissítések számlálásával, hanem a megnyitás és a mostani időpont különbségéből számold! |

## Segítség

- A Bootstrap színosztályai `!important` jelöléssel vannak megírva. Ugyanekkora erejű szabály kell ellenük.
- Bekezdésben nem lehet másik bekezdés: a böngésző az elsőt lezárja, mielőtt a másodikat megnyitná.
- A gomb `data-bs-target` értéke már a jó azonosítóra mutat.
- Az időpont ezredmásodpercben: `Date.now()`. A két számjegyű másodperchez: `String(rest).padStart(2, "0")`.
- A háttérbe tett böngészőlapon a `setInterval` ritkábban fut. Ezért csúszna el az, aki a frissítéseket számolja.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: zöld fejléc a parkolóház képével, három szolgáltatás egy sorban, bekeretezett Rólunk cím, űrlap, alul a parkolóóra](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a szolgáltatások és a szövegek egymás alatt](images/preview-narrow.png)

A harmadik szolgáltatás felugró ablaka:

![A Mobilalkalmazás ablak az oldal fölött: cím, az alkalmazás képe, leírás és Bezár gomb](images/preview-modal.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| a „Mobilalkalmazás” képre kattintasz | megnyílik az ablak, a Bezár gomb és az Esc is bezárja |
| üresen küldöd be az űrlapot | négy piros mező, a kurzor a névben |
| `kovacs` az e-mail-cím, a többi jó | csak az e-mail piros |
| mindent kijavítasz | nincs piros mező, zöld üzenet, üres űrlap |
| 59, majd 60 másodpercig vársz | 0:59 és 15 Ft, majd 1:00 és 30 Ft |

## Forrás

> A 2021. októberi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_emelt/e_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók, az ikont mi rajzoltuk. A számláló helyett parkolóóra készül.
