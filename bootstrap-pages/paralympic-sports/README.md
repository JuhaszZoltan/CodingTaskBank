# Paralimpia

**Középhaladó feladat Bootstrap 5-tel: menü és hasábok rendbetétele, kártya, és adatfájlból épített, kattintható sportágválasztó JavaScripttel.** Ajánlott idő: 75 perc.

Egy sportklub oldala a paralimpiát mutatja be. A menü nem visz sehová, a sportágak helye üres, pedig a rajzok és a leírások már megvannak.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap, még nincs csatolva; a gombok `icon` osztálya kész |
| [`data.js`](data.js) | a `sports` tömb: 22 nyári és 6 téli sportág |
| [`alpine-skiing.svg`](images/alpine-skiing.svg), [`archery.svg`](images/archery.svg), [`athletics.svg`](images/athletics.svg), [`badminton.svg`](images/badminton.svg), [`biathlon.svg`](images/biathlon.svg), [`blind-football.svg`](images/blind-football.svg), [`boccia.svg`](images/boccia.svg), [`canoe.svg`](images/canoe.svg), [`cross-country.svg`](images/cross-country.svg), [`cycling.svg`](images/cycling.svg), [`equestrian.svg`](images/equestrian.svg), [`goalball.svg`](images/goalball.svg), [`ice-hockey.svg`](images/ice-hockey.svg), [`judo.svg`](images/judo.svg), [`powerlifting.svg`](images/powerlifting.svg), [`rowing.svg`](images/rowing.svg), [`shooting.svg`](images/shooting.svg), [`sitting-volleyball.svg`](images/sitting-volleyball.svg), [`snowboard.svg`](images/snowboard.svg), [`swimming.svg`](images/swimming.svg), [`table-tennis.svg`](images/table-tennis.svg), [`taekwondo.svg`](images/taekwondo.svg), [`triathlon.svg`](images/triathlon.svg), [`wheelchair-basketball.svg`](images/wheelchair-basketball.svg), [`wheelchair-curling.svg`](images/wheelchair-curling.svg), [`wheelchair-fencing.svg`](images/wheelchair-fencing.svg), [`wheelchair-rugby.svg`](images/wheelchair-rugby.svg), [`wheelchair-tennis.svg`](images/wheelchair-tennis.svg) | a sportágak rajza |

A `sports` tömb egy eleme egy sportág. A `season` értéke `"summer"` (nyári) vagy `"winter"` (téli):

```js
{
  name: "Boccia",
  season: "summer",
  image: "images/boccia.svg",
  text: "A fehér célgolyóhoz kell a saját golyóidat minél közelebb juttatni. …",
}
```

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
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Paralimpia” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | A menü két pontja ugorjon a `hungarians`, illetve a `sports` azonosítójú részhez! |
| 3. | A főcím végén a csillag legyen felső indexben! Ha az egér fölötte van, ez jelenjen meg: „Forrás: https://hu.wikipedia.org/wiki/Paralimpiai_játékok”. |

### Magyarok a paralimpián

| # | feladat |
|---|---|
| 4. | A két hasáb aránya 4 a 8-hoz. Legyen egyforma! |
| 5. | A `https://hparalimpia.hu/tortenet` címből legyen új lapon nyíló hivatkozás, „hparalimpia.hu” szöveggel! |
| 6. | A „Kategóriák” részben a kettőspont utáni három csoport kerüljön számozatlan felsorolásba, pontosvessző nélkül! A siketlimpiáról szóló mondat maradjon utána, külön bekezdésben. |

### Sportágak

| # | feladat |
|---|---|
| 7. | A „Nyári” és a „Téli” zöld körvonalas Bootstrap-gomb legyen! |
| 8. | A rajzok (`icons`) és a leírás (`details`) `md` mérettől egymás mellett álljanak, fele-fele arányban, köztük térközzel! |
| 9. | A leírás kerüljön kártyára! A neve hármas szintű címsor a kártya fejlécében, a többi a törzsében. Tegyél be elé egy `picture` azonosítójú, jobbra lebegő képet, egyelőre a `table-tennis.svg` fájllal! |

### Saját CSS

| # | feladat |
|---|---|
| 10. | A hármas szintű címsorok kapják meg ugyanazt a formát, mint az egyes és a kettes szintűek! |
| 11. | A menüpont fehér hátterű és sötétzöld (`#14402b`) betűs, ha rajta van az egér. |
| 12. | A `section` elemekben a bekezdések sormagassága 1,7-szeres, az évszakot jelző sor (`season`) dőlt. |
| 13. | A sportág gombjának szegélye sötétzöld, ha rajta van az egér. A kiválasztotté (`selected`) `#c02b20`, a háttere `#fbe9d8`. |

### JavaScript

| # | feladat |
|---|---|
| 14. | A tömbből ciklussal hozd létre a nyári sportágak gombjait az `icons` elembe! A gomb osztálya `icon`, benne a sportág rajza, helyettesítő szöveggel és egérre megjelenő felirattal. |
| 15. | Kattintásra a sportág neve, évszaka („Nyári sportág” vagy „Téli sportág”), leírása és rajza jelenjen meg a kártyán! Mindig csak egy gombon legyen `selected` osztály. |
| 16. | A „Nyári” és a „Téli” gomb cserélje ki a sportágakat! A `count` elem írja ki, hány van belőlük: „22 sportág”. Az éppen érvényes gomb kapja meg az `active` osztályt. |
| 17. | Betöltéskor a nyári sportágak látszódjanak. Betöltés és váltás után mindig az első sportág legyen kiválasztva. |

> **Tipp:** új elem előtt ürítsd ki a tárolót: `icons.replaceChildren()`. A `data-season` attribútum értékét a `button.dataset.season` adja vissza.

## Minta

A kész oldal 1100 képpont szélesen, az íjászattal:

![A kész oldal szélesen: piros menügombok, két hasáb szöveg, alul a sportágak rajzai és az íjászat kártyája](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: a két hasáb egymás alatt, a kártya a rajzok alatt](images/preview-narrow.png)

A két mintakép nem része az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | a „Nyári” gomb aktív, 22 sportág, a kártyán az Asztalitenisz |
| az íj rajzára kattintasz | Íjászat, „Nyári sportág”, és csak ez a rajz van kiemelve |
| a „Téli” gombra kattintasz | 6 sportág, a kártyán az Alpesi sí, „Téli sportág” |
| az ablakot 700 képpontra szűkíted | a kártya a rajzok alá kerül |

## Forrás

A 2023. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_kozep/k_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A magyar érmek adatai az eredeti lapról valók. A sportágak leírását és rajzát mi készítettük, a sportágak listája az akkori állapotot mutatja; a mostanit a [Nemzetközi Paralimpiai Bizottság](https://www.paralympic.org/sports) oldalán találod.
