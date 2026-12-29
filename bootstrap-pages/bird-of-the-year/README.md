# Az év madara

**Középhaladó feladat Bootstrap 5-tel: egyforma magas madárkártyák, telefonos menü, madárhang, és évválasztó csúszka véletlen gombbal, JavaScripttel.** Ajánlott idő: 75 perc.

Egy madarász szakkör oldala bemutatja az év madarait. A szövegek és a képek megvannak, de az oldal szétfolyik, a telefonos menügomb nem nyílik, és az évválasztó sem működik.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap; a két szín a `--bird-orange` és a `--bird-cream` változóban van |
| [`data.js`](data.js) | a `winners` tömb: 1979-től 2021-ig minden év madara |
| [`stonechat.mp3`](stonechat.mp3) | a cigánycsuk hangja |
| [`banner.svg`](images/banner.svg) | a fejléc rajza |
| [`stonechat-male.jpg`](images/stonechat-male.jpg), [`stonechat-female.jpg`](images/stonechat-female.jpg) | a cigánycsuk hímje és tojója |
| [`long-eared-owl.jpg`](images/long-eared-owl.jpg), [`black-winged-stilt.jpg`](images/black-winged-stilt.jpg), [`peregrine-falcon.jpg`](images/peregrine-falcon.jpg), [`goldfinch.jpg`](images/goldfinch.jpg), [`corn-crake.jpg`](images/corn-crake.jpg) | a 2020-tól 2016-ig választott madarak |

A `winners` tömb egy eleme így néz ki: `{ year: 1985, bird: "gyöngybagoly" }`.

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A JavaScript-kódod egy új fájlba, a `script.js`-be kerüljön, a `data.js` után csatolva.
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick`, `oninput` vagy `onchange` attribútum.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és menüje

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Az év madara” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | Keskeny ablakban a menügomb nem nyit ki semmit, mert még a Bootstrap 4 attribútumait használja. Írd át a Bootstrap 5 szerint! |
| 3. | A menü végére kerüljön „Korábbi évek” pont, amely a `picker` azonosítójú részre ugrik! |

### A program és a 2021-es madár

| # | feladat |
|---|---|
| 4. | A számozott felsorolásból legyen számozatlan, a fajok neve pedig dőlt betűs! |
| 5. | A felsorolás utáni bekezdésben ez álljon: „A program honlapja: mme.hu”. Az utolsó szó új lapon nyíló hivatkozás a `https://mme.hu/` címre. |
| 6. | `lg` mérettől a program leírása és a 2021-es madár egymás mellett legyen, 5 a 7-hez arányban! |
| 7. | A 2021-es madár kerüljön kártyára! A kártyán belül `md` mérettől balra a képek, jobbra a szöveg, 5 a 7-hez arányban. A hím képe alá tedd be a tojóét is! |
| 8. | A második és a harmadik bekezdés közé kerüljön hanglejátszó a cigánycsuk hangjával! Magától ne induljon el. |

### A többi madár

| # | feladat |
|---|---|
| 9. | Az öt madár és a „Korábbi évek” rész is kártyán legyen! Telefonon egy, `md` mérettől kettő, `lg` mérettől három van egy sorban, köztük térközzel. Az egy sorban állók egyforma magasak. |
| 10. | Minden madárkép kapja meg a kész `bird` osztályt, és álljon a kártyája közepén! |
| 11. | A csúszka a Bootstrap csúszkája legyen, 1979 és 2021 között! A gomb sötét Bootstrap-gomb, a kiírt évszám nagyobb a többi szövegnél. |

### Saját CSS

| # | feladat |
|---|---|
| 12. | A fejléc képe olyan széles, mint az ablak, a magassága mindig 260 képpont, és nem torzul: ami nem fér bele, azt a böngésző levágja. |
| 13. | A címsorok színe narancs. A kártyák háttere fehér, a szegélyük 2 képpontos, narancsszínű. Csak a jobb felső és a bal alsó sarkuk kerek, 40 képpontos sugárral. |
| 14. | A felsorolás sormagassága 1,8-szeres, a hanglejátszó olyan széles, mint a szöveg. A menüpont betűje narancsszínű, ha rajta van az egér. |

### JavaScript

| # | feladat |
|---|---|
| 15. | A csúszka húzása közben azonnal jelenjen meg az évszám és az az évi madár neve, nagy kezdőbetűvel! Az adatfájlban a nevek kisbetűsek, azt ne írd át. Betöltéskor az 1979-es látszódjon. |
| 16. | A „Véletlen év” gomb válasszon egy évet a tömbből! A csúszka is álljon oda. |
| 17. | Az `other-years` bekezdés írja ki, mely más években nyert ugyanez a madár, például: „Máskor is nyert: 1980, 1981, 1999”. Ha csak egyszer, akkor ez álljon ott: „Csak egyszer választották meg.” |

> **Tipp:** ha egy csúszka értékét JavaScriptből állítod át, nem indul el az `input` eseménye. A kiírást ezért tedd függvénybe, és a gomb kezelőjéből is hívd meg.

## Minta

A kész oldal 1100 képpont szélesen, az 1994-es évvel:

![A kész oldal szélesen: naplementés fejléc, alatta a program leírása és a cigánycsuk kártyája, majd hat kártya három oszlopban](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: minden kártya egymás alatt, a menü helyén gomb](images/preview-narrow.png)

A két mintakép nem része az oldalnak. A hanglejátszó minden böngészőben kicsit más.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | 1979, Gyurgyalag, „Máskor is nyert: 2013” |
| az 1985-ös évre húzod a csúszkát | Gyöngybagoly, „Csak egyszer választották meg.” |
| a 2010-es évre húzod | Fecskék, „Máskor is nyert: 1982, 1983” |
| többször megnyomod a „Véletlen év” gombot | az évszám, a madár és a csúszka helye együtt változik |
| az ablakot telefonméretre szűkíted | a menü helyén gomb van, és kattintásra kinyílik |

## Forrás

A 2022. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A madarak rajzai és a hang az eredeti forráscsomagból valók. A rajzok: Kókay Szabolcs, [Magyar Madártani és Természetvédelmi Egyesület](https://www.mme.hu/magyarorszagmadarai). A hang: Stephan Risch, [xeno-canto XC559703](https://xeno-canto.org/559703). A fejléc saját rajz. Az évek listája: [Wikipédia](https://hu.wikipedia.org/wiki/Az_%C3%A9v_madara).
