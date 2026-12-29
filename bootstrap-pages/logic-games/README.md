# Logikai játékok

**Középhaladó feladat Bootstrap 5-tel: hasábok cseréje, képes blokkok, lépésszámító űrlap és rekordböngésző csúszka JavaScripttel.** Ajánlott idő: 75 perc.

Egy játékbolt oldala három egyszemélyes játékot mutat be. Az egyiknek hiányzik a képe, a másiknál fordítva állnak a hasábok, a számoló és a csúszka pedig semmit sem csinál.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap, még nincs csatolva; a képek `picture` osztálya kész |
| [`data.js`](data.js) | a `records` tömb: magyar Rubik-kocka-rekordok 2-estől 7-es méretig |
| [`gears.png`](images/gears.png) | a fejléc háttere |
| [`hanoi.svg`](images/hanoi.svg), [`tangram.svg`](images/tangram.svg) | a két játék rajza |
| [`cube-2.svg`](images/cube-2.svg), [`cube-3.svg`](images/cube-3.svg), [`cube-4.svg`](images/cube-4.svg), [`cube-5.svg`](images/cube-5.svg), [`cube-6.svg`](images/cube-6.svg), [`cube-7.svg`](images/cube-7.svg) | a kockák, a méretükkel a nevükben |

A `records` tömb egy eleme így néz ki: `{ size: 4, name: "Novotni Gergely", time: "24,91" }`. A hatos és a hetes kocka ideje percet is tartalmaz: `"1:36,67"`.

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A JavaScript-kódod egy új fájlba, a `script.js`-be kerüljön, a `data.js` után csatolva.
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick`, `oninput` vagy hasonló attribútum, az eseményekre a `script.js`-ben iratkozz fel.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és alja

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Logikai játékok” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | A főcím jobbra igazított, a fejléc belső margója a legnagyobb Bootstrap-térköz (`p-5`). |
| 3. | A láblécben a „Wikipédián” szó legyen új lapon nyíló hivatkozás: `https://hu.wikipedia.org/`. |

### A három játék

| # | feladat |
|---|---|
| 4. | A Hanoi tornyai első két bekezdését vond össze! |
| 5. | A Hanoi tornyai üres hasábjába kerüljön a `hanoi.svg`, értelmes helyettesítő szöveggel! |
| 6. | A tangramnál a kép legyen bal oldalon, a szöveg jobb oldalon, 4 a 8-hoz arányban! |
| 7. | Mindhárom kép rugalmas. A hasábok között legyen térköz, a tartalmuk függőlegesen középre igazított. A `picture` doboz ne a hasáb maga legyen, hanem egy elem a hasábon belül! |
| 8. | A „Magyar rekordok 2023-ban” bekezdésből legyen `legend`, a táblázat kapja meg a Bootstrap táblázatának formáját! |

### Űrlapelemek

| # | feladat |
|---|---|
| 9. | A korongok száma 1 és 30 közötti egész lehet, és kötelező. A mező és a gomb Bootstrap-formájú, egy sorban állnak a felirattal. |
| 10. | A csúszka a Bootstrap csúszkája legyen, 2 és 7 között, induláskor 3-on! |

### Saját CSS

| # | feladat |
|---|---|
| 11. | A fejléc háttere `#8b8f94` színű, bal szélén a `gears.png`, függőlegesen középen, 45% szélesen, ismétlődés nélkül. A főcím fehér, fekete, elmosódó árnyékkal. |
| 12. | A tangram képénél a vastag szürke vonal a jobb oldalra kerüljön, a bal oldalon ne legyen! |
| 13. | A `legend` fehér betűs, `#5c6166` hátterű, 20 képpontos sugárral lekerekített. A `size`, a `time` és a `holder` elem betűje másfélszeres, a korongok mezője 90 képpont széles, a lábléc hivatkozása `#ffeebf` színű. |

### JavaScript

| # | feladat |
|---|---|
| 14. | Írj `minimumSteps` nevű függvényt! A Hanoi tornyaihoz *n* koronggal legalább 2ⁿ − 1 lépés kell. |
| 15. | Az űrlap elküldésekor a `steps` elemben ez jelenjen meg: „5 koronghoz legalább 31 lépés kell.” A nagy számok ezres tagolásúak. Az oldal ne töltődjön újra! |
| 16. | A csúszka húzása közben a méret, az idő, a név és a kocka képe is változzon! A méret így jelenjen meg: „4×4”. |
| 17. | Az idő mögé „mp” kerüljön, a kettőspontos időknél „perc”. A 3×3-as rekord a HTML-ben hibás: betöltéskor is a tömb adata látszódjon! |

> **Tipp:** a hatvány jele `**`, tehát `2 ** 10` értéke 1024. A `records.find(…)` megkeresi a tömbben az első olyan elemet, amelyre a feltétel igaz.

## Minta

A kész oldal 1100 képpont szélesen, öt koronggal és a 4×4-es kockával:

![A kész oldal szélesen: fogaskerekes fejléc, alatta a Hanoi tornyai, a tangram és a Rubik-kocka, mindegyik rajzzal](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: a szövegek és a rajzok egymás alatt](images/preview-narrow.png)

A két mintakép nem része az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | 3×3, 5,65 mp, Slezák Gábor |
| a csúszkát 6-ra húzod | 6×6, 1:36,67 perc, Barát Bence, és a hatos kocka képe |
| 3 korongra kattintasz a gombra | „3 koronghoz legalább 7 lépés kell.” |
| 30 korongra | „30 koronghoz legalább 1 073 741 823 lépés kell.” |
| 0 vagy 31 korongot írsz be | a böngésző nem engedi elküldeni az űrlapot |
| telefonméretre szűkíted az ablakot | a tangram képe a szövege fölött van |

## Forrás

A 2023. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_kozep/k_infoism_23okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A rekordok az eredeti forráscsomagból valók, 2023-as állapot szerint. A fejléc képe Miguel Á. Padriñán fotója a [Pexelsről](https://www.pexels.com/hu-hu/foto/ipar-technologia-gyar-kor-3785932/), a játékokat mi rajzoltuk.
