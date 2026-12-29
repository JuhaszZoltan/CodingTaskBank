# Tisza-tó

**Középhaladó feladat Bootstrap 5-tel: képlapozó, menü, táblázat és kártyák, a látnivalók képét JavaScript cseréli.** Ajánlott idő: 75 perc.

A Tisza-tó bemutató oldala majdnem kész. Hiányzik belőle egy kép a lapozóból, a madarak része, és a látnivalók listája még semmire sem reagál.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal |
| [`style.css`](style.css) | a félkész stíluslap |
| [`data.js`](data.js) | a `sights` objektum: a látnivalók leírása, készen |
| [`script.js`](script.js) | a félkész képcsere |
| [`texts.txt`](texts.txt) | a hivatkozás címe és a madarak szövege, `UTF-8` kódolással |
| [`resting-trees.jpg`](images/resting-trees.jpg), [`reeds.jpg`](images/reeds.jpg), [`water-lilies.jpg`](images/water-lilies.jpg) | a képlapozó képei |
| [`ecocentre.svg`](images/ecocentre.svg), [`mini-village.svg`](images/mini-village.svg), [`bird-reserve.svg`](images/bird-reserve.svg), [`thermal-bath.svg`](images/thermal-bath.svg), [`horse-farm.svg`](images/horse-farm.svg), [`beach.svg`](images/beach.svg), [`pottery.svg`](images/pottery.svg) | a látnivalók rajza |
| [`snowflake-flower.jpg`](images/snowflake-flower.jpg), [`white-water-lily.jpg`](images/white-water-lily.jpg) | a két növény |
| [`kingfisher.jpg`](images/kingfisher.jpg), [`night-heron.jpg`](images/night-heron.jpg), [`cormorant.jpg`](images/cormorant.jpg) | a három madár |

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra! A `data.js`-hez nem kell nyúlnod.
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick` attribútum, az eseményekre a `script.js`-ben iratkozz fel.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és teteje

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Tisza-tó” áll. |
| 2. | Csatold a `style.css`-t a Bootstrap stíluslapja után, a `data.js`-t és a `script.js`-t pedig, ebben a sorrendben, a `body` végén! |
| 3. | A képlapozó töltse ki az ablak teljes szélességét, a széleken se maradjon rés! |
| 4. | Kerüljön be harmadik képnek a tavirózsás kép! Alul is legyen hozzá jelzőcsík. |

### Földrajz és növények

| # | feladat |
|---|---|
| 5. | A „Világörökség” szó legyen új lapon nyíló hivatkozás! |
| 6. | A táblázat kapjon csíkos Bootstrap-formát, amely az egér alatti sort is kiemeli! A fejléc cellája érje át mind a két oszlopot, középre igazított szöveggel. |
| 7. | A km2-ekben a kettes legyen felső indexben! |
| 8. | A két növény képe és neve kerüljön `figure` elembe, a név középre igazított képaláírás legyen! A képek legyenek rugalmasak, és töltsék ki az oszlopukat. |

### Látnivalók és madarak

| # | feladat |
|---|---|
| 9. | A látnivalók listája és a képe most fele-fele arányban osztozik a helyen. Legyen 3 a 9-hez! |
| 10. | A lista végére kerüljön be a „Fazekasok”, a képe neve `pottery`! |
| 11. | A növények után kerüljön új szakasz a madaraknak, `birds` azonosítóval: címsor, egy bekezdés és három kártya (`card`) képpel, címmel, szöveggel. Az oldal menüjéből is lehessen odaugrani. |
| 12. | A kártyákból telefonon egy, `sm` mérettől kettő, `lg` mérettől három legyen egy sorban, köztük térközzel, soronként egyforma magasan! |

### Saját CSS

| # | feladat |
|---|---|
| 13. | Az egyes és a kettes szintű címsor félkövér, a színe `#1f6b7a`. |
| 14. | A madarak kártyáinak háttere `#eef5f6`, a szegélye 3 képpontos, `#a9c7cd` színű. A bal felső és a jobb alsó sarkuk 48 képpontos sugárral lekerekített, a kép sem lóghat ki belőle. A képek egyforma, 220 képpont magasak, de nem torzulnak. |

### JavaScript

| # | feladat |
|---|---|
| 15. | Ha a lista egyik gombjára kattintasz, a gombbal fusson le a `showSight` függvény! Az összes gombra ciklussal iratkozz fel. |
| 16. | A `showSight` rossz helyen keresi a képet. Javítsd ki! |
| 17. | A kép alatti szöveg is cserélődjön: a `sights` objektumból vedd ki, a kulcsa a gomb `data-sight` értéke. |
| 18. | Mindig a kiválasztott gomb legyen kiemelve (`active`), a korábbi már ne! |

## Minta

A kész oldal 1100 képpont szélesen, a „Fazekasok” kiválasztása után:

![A kész oldal szélesen: fent a képlapozó, alatta a földrajz táblázattal, a látnivalók listája egy nagy rajzzal, két virág és három madárkártya](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt, a menü gomb mögött](images/preview-narrow.png)

A két mintakép nem része az oldalnak. A képlapozón nálad éppen másik kép is lehet.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| a képlapozót kétszer továbblapozod | a tavirózsák látszanak, alul a harmadik csík világít |
| a „Lovastanya” gombra kattintasz | a patkós rajz jelenik meg, a szöveg így kezdődik: „Lóháton olyan ösvényekre”, és csak ez a gomb van kiemelve |
| az ablakot 700 képpontra szűkíted | két madárkártya van egy sorban, a látnivalók rajza a lista alatt |
| az ablakot 400 képpontra szűkíted | a menü egy gomb mögött van, a kártyák egymás alatt |

## Forrás

A 2020. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A fotók és a madárrajzok az eredeti forráscsomagból valók; a madarakat Kókay Szabolcs rajzolta, a képek forrása a [Magyar Madártani és Természetvédelmi Egyesület](https://www.mme.hu/). A látnivalók rajzait mi készítettük.
