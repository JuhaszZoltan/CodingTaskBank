# Gitár

**Középhaladó feladat Bootstrap 5-tel: hasábok, hanglejátszó, felugró nagyítás, típusválasztó képcserével és hangmagasság-számoló JavaScripttel.** Ajánlott idő: 75 perc.

Egy zeneiskola oldala a gitárt mutatja be. A szöveg megvan, de a képek kilógnak, a gitárfajták gombjai nem csinálnak semmit, és hallani sem lehet a hangszert.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap; a barna szín a `--wood` változóban van |
| [`data.js`](data.js) | a `strings` tömb: a hat húr neve és rezgésszáma |
| [`guitar-scale.mp3`](guitar-scale.mp3) | egy skála klasszikus gitáron |
| [`headstock.svg`](images/headstock.svg) | a fejléc rajza |
| [`acoustic.jpg`](images/acoustic.jpg), [`electric.jpg`](images/electric.jpg), [`acoustic-bass.jpg`](images/acoustic-bass.jpg), [`electric-bass.jpg`](images/electric-bass.jpg) | a négy gitárfajta |
| [`parts.jpg`](images/parts.jpg) | a gitár részei |
| [`woodcut.jpg`](images/woodcut.jpg) | régi fametszet |

A `strings` tömb egy eleme így néz ki: `{ name: "A", frequency: 110 }`. A szám az üres húr rezgésszáma hertzben.

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A JavaScript-kódod egy új fájlba, a `script.js`-be kerüljön, a `data.js` után csatolva.
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick`, `oninput` vagy hasonló attribútum, az eseményekre a `script.js`-ben iratkozz fel.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és menüje

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Gitárok” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | A fejlécbe kerüljön be a `headstock.svg`! Csak díszítés, ezért a helyettesítő szövege üres. |
| 3. | A menübe a „Története” után kerüljön „Hangja” pont, amely a `sound` azonosítójú részre ugrik! A „Fej”, a „Nyak” és a „Test” pont azért nem működik, mert a címsoroknak nincs azonosítójuk. Pótold! |
| 4. | A két hasáb `md` mérettől álljon egymás mellett, 5 a 7-hez arányban, telefonon egymás alatt! |

### Története és hangja

| # | feladat |
|---|---|
| 5. | Az első bekezdésből a csillagnál legyen kettő, a csillag maga tűnjön el! |
| 6. | A fametszet most ne látszódjon, de a kódja maradjon meg a HTML-ben! |
| 7. | A négy gitárfajta számozatlan listában álljon, a gombjaik kapják meg a `list-group-item` és a `list-group-item-action` osztályt, az első az `active` osztályt is! A lista és a kép egymás mellett legyen, 7 az 5-höz arányban. |
| 8. | Az „Így szól egy klasszikus gitár:” sor alá kerüljön hanglejátszó a kapott hanggal! Magától ne induljon el. |
| 9. | A húr listája, a csúszka és a felirataik kapják meg a Bootstrap űrlaposztályait! |

### Nagyítás

| # | feladat |
|---|---|
| 10. | A `parts.jpg` legyen rugalmas, és kerüljön egy gombra! A gomb nyissa meg a Bootstrap felugró ablakát (`modal`, `modal-xl` méretben), benne ugyanezzel a képpel, címmel és bezáró gombbal. Ehhez nem kell JavaScriptet írnod. |

### Saját CSS

| # | feladat |
|---|---|
| 11. | A fejléc képe olyan széles, mint az ablak, 125 képpont magas, és nem torzul. Ha nem fér ki, a jobb széle maradjon látható! |
| 12. | A gitárfajták előtt ne legyen listajel. A gomb betűje barna, a háttere `#f1e6d6`, ha rajta van az egér; a kiválasztotté fehér betűs, barna hátterű. |
| 13. | A gitár képe legfeljebb 340 képpont magas, a hanglejátszó olyan széles, mint a hasáb. |

### JavaScript

| # | feladat |
|---|---|
| 14. | Ha egy gitárfajtára kattintasz, cserélődjön a kép és a helyettesítő szövege is! A fájl neve a gomb `data-type` értéke. Mindig a kiválasztott gomb legyen kiemelve. |
| 15. | Töltsd fel a húrok listáját a `strings` tömbből ciklussal! |
| 16. | A húr váltásakor és a csúszka húzása közben is frissüljön a `frequency` elem: „A, 5. bund: 146,8 Hz”. Nulla bundnál „A, üres húr: 110 Hz” álljon ott. Betöltéskor az első húr látszódjon. |

> **Tipp:** minden bund ugyanannyiszor nagyobb rezgésszámot ad, és tizenkét bund éppen kétszereset. Az *n*-edik bund hangja ezért: `frequency * 2 ** (n / 12)`.

## Minta

A kész oldal 1100 képpont szélesen, az elektromos gitárral és az A húr ötödik bundjával:

![A kész oldal szélesen: gitárnyakas fejléc, balra a gitárfajták és a hangmagasság-számoló, jobbra a gitár részei](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: a két hasáb egymás alatt, a menü helyén gomb](images/preview-narrow.png)

A két mintakép nem része az oldalnak. A hanglejátszó minden böngészőben kicsit más.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | akusztikus gitár, „E (mély), üres húr: 82,4 Hz” |
| az A húrt választod, és a 12. bundra húzod a csúszkát | „A, 12. bund: 220 Hz”, az üres húr kétszerese |
| a mély E húr 5. bundját nézed | „E (mély), 5. bund: 110 Hz”, ugyanaz a hang, mint az üres A húr |
| az „Elektromos basszusgitár” gombra kattintasz | kicserélődik a kép, és csak ez a gomb van kiemelve |
| a gitár részeit mutató képre kattintasz | nagyban is megjelenik, az Esc billentyűre bezárul |

## Forrás

A 2024. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_kozep/k_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A gitárok képe, a fametszet és a hang az eredeti forráscsomagból való; az eredeti lap a [Wikipédiát](https://hu.wikipedia.org/wiki/Git%C3%A1r) nevezi meg forrásnak, az elektromos gitár képe a [Wikimedia Commonson](http://commons.wikimedia.org/wiki/File:GL_Legacy_93.jpg) van. A fejléc rajza és a hangmagasság-számoló a miénk.
