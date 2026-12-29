# Ásványvíz

**Középhaladó feladat Bootstrap 5-tel: menü, táblázatok és űrlap rendbetétele, és szabályok alapján dolgozó címkeolvasó JavaScripttel.** Ajánlott idő: 75 perc.

Mit írhat a gyártó az ásványvíz palackjára? Ezt mutatná meg egy oldal a beírt összetételből, de még félkész: a menü nem működik, az űrlap szétcsúszott, és a szabályokat senki nem alkalmazza.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap, még nincs csatolva; a zöld szín a `--bottle-green` változóban van |
| [`data.js`](data.js) | a `rules` tömb: mikor mi írható a palackra |
| [`spring.svg`](images/spring.svg) | a főcím háttere |
| [`bottle.svg`](images/bottle.svg) | a palack rajza |

A `rules` tömb egy eleme egy szabály. Az `ingredient` az összetevő mezőjének azonosítója is:

```js
{ ingredient: "calcium", relation: "above", limit: 150, label: "Kalciumot tartalmaz" }
```

A `relation` értéke `"above"`, ha a mennyiségnek nagyobbnak kell lennie a határnál, és `"below"`, ha kisebbnek. A pontosan határon lévő érték egyiknek sem felel meg.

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
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Ásványvíz” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | A menüpontok sorrendben az `about`, az `ingredients` és a `label-reader` azonosítójú részre ugorjanak! |
| 3. | A menü telefonon nem fér el. `sm` méret alatt kerüljön egy gomb mögé, ahogy a Bootstrap leírásában! |
| 4. | A `main` legyen Bootstrap-konténer, függőleges belső margóval! |

### Szöveg és táblázatok

| # | feladat |
|---|---|
| 5. | Az első szakasz két része `md` mérettől álljon egymás mellett, 5 a 7-hez arányban! |
| 6. | A „Kationok” és az „Anionok” bekezdésből legyen hármas szintű címsor! |
| 7. | Az „Összetevők” három hasábjának aránya `md` mérettől 5 : 2 : 5, függőlegesen középre igazítva. A középsőbe kerüljön a palack rugalmas képe! |
| 8. | A táblázatok csíkos Bootstrap-táblázatok. A képletekben a töltés felső, a darabszám alsó indexben áll, például: Mg²⁺, SO₄²⁻. |

### Űrlap

| # | feladat |
|---|---|
| 9. | A mezők és a felirataik Bootstrap-formájúak. Telefonon kettő, `md` mérettől négy legyen egy sorban, térközzel! |
| 10. | Negatív számot ne fogadjanak el, tizedes törtet viszont igen! |
| 11. | Az eredmény (`labels`) `lg` mérettől az űrlap mellé kerüljön, 8 a 4-hez arányban! A lista `list-group` legyen. |

### Saját CSS

| # | feladat |
|---|---|
| 12. | A főcím háttere a `spring.svg`: kitölti a helyet, középre igazítva. A belső margója függőlegesen 48, vízszintesen 24 képpont, a sarkai 20 képpontos sugárral lekerekítettek. |
| 13. | A táblázatokban a második oszlop középre, a harmadik jobbra igazított. |
| 14. | A menüből ugorva a rögzített menüsor ne takarja el a szakasz címét! |
| 15. | A lábléc háttere `#343a40`, a szövege fehér és középre igazított, függőlegesen is van belső margója. A hivatkozása `#a9d8c0`, az egér alatt fehér. A jelölések háttere `#e3f1ea`. |

### JavaScript

| # | feladat |
|---|---|
| 16. | Írj `matches` nevű függvényt! Egy szabályt kap, a megfelelő mezőből kiolvassa a mennyiséget, és igazat ad vissza, ha a szabály teljesül. Üres mezőre egyik szabály sem teljesül. |
| 17. | A `labels` listában azoknak a szabályoknak a szövege jelenjen meg, amelyek teljesülnek! Az új listaelemek osztálya `list-group-item`. |
| 18. | Ha egyik sem teljesül, ez álljon ott: „Egyik jelölés sem.” |
| 19. | A lista betöltéskor és minden módosításkor frissüljön, már gépelés közben is! Az Enter billentyűre az oldal ne töltődjön újra. |

> **Tipp:** az `input` esemény az űrlapig is eljut, ezért elég egyszer, a `form` elemen figyelned. A mezőt a szabályból így találod meg: `` document.querySelector(`#${rule.ingredient}`) ``

## Minta

A kész oldal 1100 képpont szélesen, a Zúgó-forrás adataival:

![A kész oldal szélesen: hegyes fejléckép, két táblázat, köztük a palack, alul az űrlap és mellette a három jelölés](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: a táblázatok, a palack és az űrlap egymás alatt, a menü helyén gomb](images/preview-narrow.png)

A két mintakép nem része az oldalnak. A menüsort a képek kedvéért nem rögzítettük.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | három jelölés: hidrogén-karbonátot, kalciumot és magnéziumot tartalmaz |
| a nátriumot 19,9-re írod | megjelenik negyediknek: „Alkalmas nátriumszegény étrendhez” |
| a nátriumot pontosan 20-ra írod | a negyedik jelölés eltűnik |
| a szulfátot és a kloridot 201-re írod | ezek is megjelennek, összesen öt jelölés |
| minden mezőt kiürítesz | „Egyik jelölés sem.” |

## Forrás

A 2024. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A víz összetételét kitaláltuk, a képeket mi rajzoltuk. A határértékek a [2009/54/EK irányelv](https://eur-lex.europa.eu/eli/dir/2009/54/oj) III. mellékletéből valók; a gyógyhatásról szóló részt kihagytuk.
