# Tour de Hongrie

**Középhaladó feladat Bootstrap 5-tel: képes oszlopok, lenyíló szakaszlista (accordion), és egy csúszka, amely JavaScripttel mutatja meg 41 verseny dobogósait.** Ajánlott idő: 75 perc.

Egy kerékpáros szurkolói oldal a magyar körverseny történetét mutatja be. A szöveg nagy része megvan, de hiányzik két szakasz, a trikó óriási, és a csúszka nem csinál semmit.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal |
| [`style.css`](style.css) | a félkész stíluslap; a sötétkék szín a `--tour-blue` változóban van |
| [`data.js`](data.js) | az `editions` tömb: 41 verseny első három helyezettje |
| [`texts.txt`](texts.txt) | a hiányzó két szakasz szövege |
| [`route-1962.jpg`](images/route-1962.jpg), [`finish-1964.jpg`](images/finish-1964.jpg), [`stages-2020.svg`](images/stages-2020.svg) | két régi kép és a 2020-as verseny vázlatos térképe |
| [`jersey.svg`](images/jersey.svg), [`bikes.png`](images/bikes.png) | a sárga trikó rajza és a háttérminta |

Az `editions` tömb egy eleme egy verseny. A `podium` tömbben a három helyezett áll, sorrendben:

```js
{
  number: 24,
  podium: [
    { name: "Szergej Ivanov", country: "RUS", time: "25:13:28" },
    { name: "Kaveckij", country: "BLR", time: "+1 p 54 mp" },
    { name: "Jens Dittmann", country: "GER", time: "+2 p 13 mp" },
  ],
}
```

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
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Tour de Hongrie” áll. |
| 2. | A menü második pontjának szövege „2020” legyen! Utána következzen egy harmadik, „Dobogósok” pont, amely a `timeline` azonosítójú részre ugrik. |

### Története

| # | feladat |
|---|---|
| 3. | A szövegben a „Németországot megszégyenítő pontossággal” idézet a Nemzeti Sportból. Jelöld idézetnek a megfelelő HTML-elemmel! Az idézőjelet a böngésző teszi ki, ne írd be. |
| 4. | Az 1962-es térkép alá kerüljön be ugyanolyan szerkezettel az 1964-es kép! A felirata „Célfotó az 1964-es versenyen”, a helyettesítő szövege írja le, mi látszik a képen. |

### A 2020-as verseny

| # | feladat |
|---|---|
| 5. | A bevezetőben a „honlapján” szó legyen új lapon nyíló hivatkozás erre a címre: `https://www.tourdehongrie.hu/` |
| 6. | A lenyíló listába a `texts.txt` alapján vedd fel a 4. és az 5. szakaszt is, a meglévők mintájára! Egyszerre csak egy szakasz legyen nyitva, induláskor az első. |
| 7. | A lista és a térkép `lg` mérettől kerüljön egymás mellé, fele-fele arányban, köztük térközzel! Széles képernyőn a lista legyen bal oldalon, telefonon a térkép legyen felül. A HTML-ben ne cseréld fel őket! |

### Dobogósok

| # | feladat |
|---|---|
| 8. | A csúszka a Bootstrap csúszkája legyen, a felirata pedig űrlapcímke! A legkisebb értéke 1, a legnagyobb 41. |
| 9. | A trikó 200 képpont széles és 183 képpont magas. `sm` mérettől az eredmények mellett legyen, középre igazítva, telefonon fölöttük. |

### Saját CSS

| # | feladat |
|---|---|
| 10. | Az oldal háttere a `bikes.png` mintája. A `panel` osztályú részek háttere 85%-ban átlátszatlan fehér, a belső margójuk 24, a sarkaik sugara 24 képpont. |
| 11. | A `picture` osztályú képek szegélye 3 képpontos, sötétkék, a sarkai 15 képpontos sugárral lekerekítettek. |
| 12. | A kettes szintű címsorok félkövérek, az idézet dőlt. A képaláírás dőlt, és 80%-os betűméretű. |
| 13. | A dobogósok listájában minden elem bal oldalán 3 képpontos sötétkék vonal van, a szövegtől 8 képpontra. Az elemek között is 8 képpont a távolság. |

### JavaScript

| # | feladat |
|---|---|
| 14. | A csúszka húzása közben azonnal frissüljön a verseny sorszáma a `number` elemben, és a három dobogós neve, országkódja és ideje a listában! |
| 15. | A magyar versenyzők (`HUN`) félkövéren jelenjenek meg, a többiek nem. Ehhez vegyél fel egy osztályt a stíluslapba, és azt add hozzá vagy vedd el! |
| 16. | A `home-wins` elemben jelenjen meg, hányszor nyert magyar versenyző! A számot a program számolja ki a tömbből. |

> **Tipp:** a csúszka húzás közben `input`, elengedéskor `change` eseményt küld. Egy osztályt a `classList.toggle("osztály", feltétel)` a feltételtől függően ad hozzá vagy vesz el.

## Minta

A kész oldal 1100 képpont szélesen, a 40. versennyel:

![A kész oldal szélesen: fent a történet két régi képpel, középen a lenyíló szakaszlista és a térkép, alul a csúszka, a trikó és a dobogósok](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt, a térkép a szakaszlista fölött](images/preview-narrow.png)

A két mintakép nem része az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | „Az első 41 versenyt 19 alkalommal nyerte magyar versenyző.” |
| a csúszkát az elejére húzod | 1. Tour de Hongrie: Jerzsabek Károly, Ladányi Gedeon, Bouska II. József; mindhárom félkövér |
| a 24. versenyre állsz | Szergej Ivanov, Kaveckij, Jens Dittmann; egyik sem félkövér |
| a 40. versenyre állsz | Krists Neilands (LAT) 21:12:00; a 2. és a 3. helyezett félkövér |
| rákattintasz az 5. szakaszra | kinyílik, az addig nyitott szakasz pedig becsukódik |
| az ablakot telefonméretre szűkíted | a térkép a szakaszlista fölé, a trikó az eredmények fölé kerül |

## Forrás

A 2021. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_kozep/k_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A két régi kép, az eredmények és a szakaszok adatai az eredeti forráscsomagból, a [Tour de Hongrie honlapjáról](https://www.tourdehongrie.hu/) valók. A háttérminta a [Pixabay](https://pixabay.com/hu/illustrations/minta-ker%C3%A9kp%C3%A1r-bicikli-5438749/) képe, a térképet és a trikót mi rajzoltuk; az útvonalak csak vázlatosak.
