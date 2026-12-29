# Balaton

**Középhaladó feladat Bootstrap 5-tel: füles oldal átrendezése, képaláírások, és kereshető hallista JavaScripttel.** Ajánlott idő: 90 perc.

Egy horgászegyesület oldala a Balatont mutatja be, három fülön. A szövegek készen vannak, de az oldal egyetlen oszlopban folyik szét, és a halak listája üres.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, a szövegek már benne vannak |
| [`style.css`](style.css) | a félkész stíluslap; a sötétkék szín a `--lake-blue` változóban van |
| [`data.js`](data.js) | a `fishes` tömb: a tó tizenegy őshonos hala |
| [`header.jpg`](images/header.jpg) | a fejléc háttere |
| [`map.png`](images/map.png), [`reeds.jpg`](images/reeds.jpg), [`sailboat.jpg`](images/sailboat.jpg), [`seuso-plate.jpg`](images/seuso-plate.jpg) | a térkép és a szöveg képei |
| [`asp.jpg`](images/asp.jpg), [`bream.jpg`](images/bream.jpg), [`carp.jpg`](images/carp.jpg), [`catfish.jpg`](images/catfish.jpg), [`chub.jpg`](images/chub.jpg), [`pike.jpg`](images/pike.jpg), [`pikeperch.jpg`](images/pikeperch.jpg), [`roach.jpg`](images/roach.jpg), [`sichel.jpg`](images/sichel.jpg), [`tench.jpg`](images/tench.jpg), [`white-bream.jpg`](images/white-bream.jpg) | a halak |

A `fishes` tömb egy eleme egy hal. Az `otherNames` a népies nevek tömbje, lehet üres is:

```js
{
  name: "Compó",
  latin: "Tinca tinca",
  otherNames: ["cigányhal", "doktorhal"],
  url: "https://hu.wikipedia.org/wiki/Compó",
  image: "images/tench.jpg",
}
```

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A JavaScript-kódod egy új fájlba, a `script.js`-be kerüljön, a `data.js` után csatolva (a `data.js` csatolása kész).
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick`, `oninput` vagy hasonló attribútum, az eseményekre a `script.js`-ben iratkozz fel.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje és a fülek

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „Balaton” áll. |
| 2. | A „Sport” és a „Művészet” fülből legyen egyetlen „Sport és művészet” fül, `sport-and-art` azonosítóval! A tartalmuk `md` mérettől egymás mellett, két egyforma széles oszlopban álljon. |

### Névjegy

| # | feladat |
|---|---|
| 3. | A táblázat és a térkép `md` mérettől kerüljön a szöveg mellé, 4 a 8-hoz arányban! |
| 4. | A táblázat csíkos és tömör (`table-sm`) Bootstrap-táblázat legyen, a km2-ben a kettes felső indexben! |
| 5. | A név eredetéről szóló két bekezdés kerüljön `blockquote` elembe! |

### Képek és hallista

| # | feladat |
|---|---|
| 6. | A nádas, a vitorlás és a Seuso-tál képe és felirata kerüljön `figure` elembe, középre igazított képaláírással! Ezek a képek és a térkép rugalmasak, a sarkuk lekerekített. |
| 7. | Az „Élővilág” fülön a növények és a halak `lg` mérettől álljanak egymás mellett, 4 a 8-hoz arányban! |
| 8. | A kereső a Bootstrap beviteli mezője legyen. Alatta a hallista és a kiválasztott hal képe `sm` mérettől kerüljön egymás mellé, 5 a 7-hez arányban! |

### Saját CSS

| # | feladat |
|---|---|
| 9. | A fejléc 280 képpont magas, a háttere a `header.jpg`: kitölti a helyet, középre igazítva, torzítás nélkül. A címsor 48 képponttal lejjebb kezdődik, és fehér, elmosódó árnyéka van. |
| 10. | A fülek tartalma (`tab-content`) fehér hátterű, 24 képpont belső margóval és vékony szegéllyel; felül nincs szegély, alul 20 képpontos sugárral lekerekített. |
| 11. | A táblázat első oszlopa félkövér és sötétkék. A színhez a változót használd! |
| 12. | Az idézet dőlt, világoskék hátterű, bal oldalán 12 képpontos, sötétkék vonallal. |

### JavaScript

| # | feladat |
|---|---|
| 13. | Töltsd fel a `fish-list` elemet a tömbből ciklussal! Minden hal egy gomb, `list-group-item` és `list-group-item-action` osztállyal, rajta a hal neve. |
| 14. | Kattintásra jelenjen meg a `fish-card` elem a hal képével, nevével és latin nevével, a „Kattints egy hal nevére!” szöveg pedig tűnjön el! A kép a hal oldalára mutató hivatkozás. |
| 15. | Az `other-names` elembe kerüljön a többi név, például: „Más néven: cigányhal, doktorhal”. Ha nincs másik neve, az elem legyen üres! |
| 16. | Mindig csak a kiválasztott hal gombja legyen kiemelve (`active`)! |
| 17. | A kereső gépelés közben szűkítse a listát! A kis- és nagybetű ne számítson, és a népies nevek között is keressen: a „búza” szóra a Bodorka jelenjen meg. |

> **Tipp:** a keresés előtt fűzd egy szöveggé a hal összes nevét, és azt alakítsd kisbetűssé. Az `includes` megmondja, benne van-e a keresett rész; az üres szöveget mindenben megtalálja.

## Minta

A kész oldal 1100 képpont szélesen, az „Élővilág” fülön, a csukával:

![A kész oldal szélesen: tájképes fejléc, alatta három fül, balra a növények, jobbra a hallista és a csuka képe](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt](images/preview-narrow.png)

A két mintakép nem része az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történik |
|---|---|
| megnyitod az „Élővilág” fület | tizenegy hal neve látszik, kép még nincs |
| a „Compó” nevére kattintasz | kép, „Compó (Tinca tinca)”, „Más néven: cigányhal, doktorhal” |
| utána a „Karikakeszeg” nevére | a „Más néven” sor eltűnik, és csak ez a gomb van kiemelve |
| beírod: „keszeg” | öt hal marad: Balin, Bodorka, Dévérkeszeg, Garda, Karikakeszeg |
| beírod: „BÚZA” | csak a Bodorka marad |
| kitörlöd a keresőt | újra mind a tizenegy hal látszik |

## Forrás

A 2022. októberi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_kozep/k_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A képek és a halak adatai az eredeti forráscsomagból valók, az eredeti lap a [Wikipédiát](https://hu.wikipedia.org/wiki/Balaton) nevezi meg forrásnak; a vitorlás képét Cserta Gábor készítette, a [harcsáé](http://commons.wikimedia.org/wiki/File:Silurus_glanis_01.jpg), a [karikakeszegé](http://commons.wikimedia.org/wiki/File:BliccaBjoerkna38cm.JPG) és a [nádasé](https://commons.wikimedia.org/wiki/File:N%C3%A1das_-_Als%C3%B3r%C3%A9t,_Balatonkenese,_2015.07.16.JPG) a Wikimedia Commonson van. A tó méretei a [KSH táblázatából](https://www.ksh.hu/docs/eng/xstadat/xstadat_annual/i_fol001.html) származnak.
