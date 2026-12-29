# Trolibusz

**Középhaladó feladat Bootstrap 5-tel: képek rácsban, számozott rajz és felsorolás egymás mellett, járatkereső és „Fel” gomb JavaScripttel.** Ajánlott idő: 75 perc.

Egy közlekedési klub oldala a trolibuszokról szól. A szöveg megvan, de a képek kilógnak, a rajz számai mellé nem kerültek számok, és a járatkereső üres.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap; a piros szín a `--trolley-red` változóban van |
| [`data.js`](data.js) | a `lines` tömb: a budapesti járatok és a végállomásaik |
| [`ikarus-280.jpg`](images/ikarus-280.jpg), [`ikarus-411.svg`](images/ikarus-411.svg), [`man.jpg`](images/man.jpg), [`solaris.jpg`](images/solaris.jpg) | a négy jármű |
| [`parts.png`](images/parts.png) | a trolibusz rajza számozott részekkel |

A `lines` tömb egy eleme így néz ki: `{ number: 72, from: "Orczy tér", to: "Zugló vasútállomás" }`.

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A JavaScript-kódod egy új fájlba, a `script.js`-be kerüljön, a `data.js` után csatolva.
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick` vagy `onchange` attribútum.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és menüje

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Trolibuszok” áll. A `style.css` a Bootstrap stíluslapja után legyen csatolva! |
| 2. | A bevezető végére kerüljön új lapon nyíló hivatkozás „Bővebben a Wikipédián” szöveggel, a címe: `https://hu.wikipedia.org/wiki/Trolibusz` |
| 3. | A menü kapjon egy ötödik pontot a „Budapesti járatok” részhez, és görgetéskor maradjon az ablak tetején! |

### Képek és felépítés

| # | feladat |
|---|---|
| 4. | A négy jármű képe és felirata kerüljön `figure` elembe, középre igazított képaláírással! Telefonon egy, `sm` mérettől kettő, `lg` mérettől négy legyen egy sorban, köztük térközzel. A képek rugalmasak, lekerekített sarokkal. |
| 5. | A „Felépítése” részben a rajz és a felsorolás `lg` mérettől kerüljön egymás mellé, 8 a 4-hez arányban, függőlegesen középre igazítva! A rajz legyen bélyegkép-keretben (`img-thumbnail`), és a felsorolás előtt. |
| 6. | A felsorolás sorszámai egyezzenek a rajz számaival! |
| 7. | A járatkereső űrlapja kapja a `line-form` azonosítót, a listája és a felirata a Bootstrap űrlaposztályait! A `stops` bekezdés kerüljön az űrlapon belülre: legyen nagyobb, félkövér és középre igazított. |

### Saját CSS

| # | feladat |
|---|---|
| 8. | A kettes szintű címsorok pirosak, csupa nagybetűsek, 1 képpont betűközzel. A színhez a változót használd! |
| 9. | Ha az egér a menü egyik pontján van, annak a betűje piros, a háttere fehér legyen! |
| 10. | Az űrlap szegélye 2 képpontos, piros, a sarkai 16 képpontos sugárral lekerekítettek. |
| 11. | A „Fel” gomb rögzített helyen, a jobb alsó sarokban áll, 1rem margóval, fehér betűvel, piros háttérrel. Ha az egér rajta van, a háttere `#555`. A helyzetéhez Bootstrap-osztályokat használj! |

### JavaScript

| # | feladat |
|---|---|
| 12. | A `data.js` tömbjéből hiányzik a 83-as: a Fővám tér és az Orczy tér között jár. Pótold! |
| 13. | Töltsd fel a listát a `lines` tömbből ciklussal! A járatok száma legyen a lehetőségek szövege és értéke is. |
| 14. | Ha a felhasználó másik járatot választ, a `stops` bekezdésben jelenjen meg a két végállomás, köztük gondolatjellel! Betöltéskor az első járaté látszódjon. |
| 15. | A „Fel” gomb az oldal tetejére görgessen! Induláskor ne látszódjon, csak akkor, ha az oldalt már legalább 300 képponttal lejjebb görgették. |

> **Tipp:** a görgetés helyét a `window.scrollY` adja meg, a változását a `window` `scroll` eseménye jelzi. A lista `value` értéke mindig szöveg, a tömbben viszont szám áll.

## Minta

A kész oldal 1100 képpont szélesen, a 83-as járattal:

![A kész oldal szélesen: négy troli képe egy sorban, középen a számozott rajz és a felsorolás, alul a járatkereső](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt](images/preview-narrow.png)

A két mintakép nem része az oldalnak. A „Fel” gomb azért nem látszik rajtuk, mert az oldal a tetejére van görgetve.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az oldalt | a listában 13 járat van, alatta ez áll: „Kossuth Lajos tér – Erzsébet királyné útja, aluljáró” |
| a 77-est választod | „Puskás Ferenc Stadion – Kála utca” |
| a 83-ast választod | „Fővám tér – Orczy tér” |
| legörgetsz az oldal aljára | megjelenik a „Fel” gomb; rákattintasz, és újra fent vagy, a gomb pedig eltűnik |
| az ablakot 700 képpontra szűkíted | két troli van egy sorban, a rajz a felsorolás fölött |

## Forrás

A 2021. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_kozep/k_infoism_21maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A képek és a járatok adatai az eredeti forráscsomagból valók, a járatok az akkori állapotot mutatják. Az Ikarus 411-est mi rajzoltuk. A [Solaris](https://commons.wikimedia.org/wiki/File:SST-18A_(9004).jpg), az [Ikarus 280](https://commons.wikimedia.org/wiki/File:Trolleybus_(247)_Budapest.jpg), a [MAN](https://commons.wikimedia.org/wiki/File:77-es_trolibusz_(363).jpg) és az alkatrészek [rajza](https://commons.wikimedia.org/wiki/File:%D0%A7%D0%B5%D1%80%D1%82_%D0%A2%D1%80%D0%BE%D0%BB%D0%BB.PNG) a Wikimedia Commonson van.
