# Sárkányhajó

**Alapvizsga-szintű feladat Bootstrap 5-tel: rugalmas képek, két töréspontos rács, táblázat és egy kevés saját CSS.** Ajánlott idő: 60 perc.

Egy evezősklub új tagokat keres a sárkányhajójába. Az oldalukat a legtöbben a vízparton, telefonról nyitják meg, ezért az elrendezést a Bootstrap rácsára bízod.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal minden szövege, `UTF-8` kódolással |
| [`race.jpg`](images/race.jpg) | a fejléc képe, egy verseny fotója |
| [`drummer.svg`](images/drummer.svg), [`paddlers.svg`](images/paddlers.svg), [`helm.svg`](images/helm.svg) | a dobos, az evezősök és a kormányos |

## Követelmények

- Az `index.html` és a `style.css` egymás mellett legyen, a képek az `images` mappában.
- **Bootstrap 5**-öt használj, a [hivatalos oldalról](https://getbootstrap.com/) csatolva. JavaScript nem kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát.

## Feladatok

### Alapok

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a `viewport` be van állítva, a böngészőfülön „Sárkányhajózás” áll. |
| 2. | Csatold a Bootstrap stíluslapját, **utána** a sajátodat! |
| 3. | Az oldal `header`, `main` és `footer` részből áll. A `main` egyben Bootstrap-konténer. |

### Tartalom és Bootstrap

| # | feladat |
|---|---|
| 4. | A fejléc tetején a `race.jpg` áll, teljes szélességben, rugalmasan. Alatta középre igazítva az egyes szintű címsor, a mottó kiemelt bekezdésként (`lead`) és a menü. |
| 5. | A menü `nav` elemben lévő három link: a „Története”, a „Ki mit csinál a hajóban?” és a „Versenytávok” részhez ugrik. A linkek között legyen vízszintes margó! |
| 6. | A négy alcím kettes szintű címsor. A „Története” szövege két bekezdés. |
| 7. | A „Ki mit csinál a hajóban?” rész három oszlop: a kép, alatta hármas szintű címsorként a szerep neve, majd a leírása. Telefonon egymás alatt, `md` mérettől egymás mellett álljanak, köztük mindkét esetben térközzel! |
| 8. | Mind a három kép rugalmas, és van értelmes helyettesítő szövege. A három oszlopban lévő dobozok a `role` osztályt kapják. |
| 9. | A versenytávok csíkos Bootstrap-táblázatban vannak, fejlécsorral. |
| 10. | Az „első edzés” dolgai felsorolásban állnak, a klubról szóló mondat alattuk, fontos kiemeléssel (`strong`). |
| 11. | A távok és az első edzés `lg` mérettől kerüljenek egymás mellé: a táblázaté 7, a felsorolásé 5 egység a tizenkettőből. Kisebb képernyőn egymás alatt legyenek. |
| 12. | A lábléc középre igazított, függőleges belső margóval. A szövetség neve új lapon nyíló link. |

### Saját CSS

| # | feladat |
|---|---|
| 13. | Az oldal háttere `#eef7fa`, a szövegszín `#14303f`, az egyes és a kettes szintű címsorok színe `#a92a21`. |
| 14. | A `role` dobozok fehérek, 16 képpont belső margóval, 8 képpont sugarú lekerekítéssel, alul 4 képpontos, `#f2b632` színű szegéllyel. Egymás mellett egyforma magasak legyenek! |
| 15. | A lábléc háttere `#14303f`, a szövege fehér, a linkje `#f2b632` színű. Ha az egér a linken van, az is fehér. |

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: fent a verseny fotója, alatta három oszlop, legalul a táblázat és a felsorolás egymás mellett](images/preview-wide.png)

És így 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A két mintakép nem része az oldalnak.

## Ellenőrizd

| ablakszélesség | a három szerep | a táblázat és a felsorolás |
|---|---|---|
| 700 képpont | egymás alatt | egymás alatt |
| 800 képpont | egymás mellett | egymás alatt |
| 1000 képpont | egymás mellett | egymás mellett |

## Forrás

Az ötlet a 2019. májusi középszintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_kozep/k_infoism_19maj_fl.pdf). A szöveget és a kért formázást átdolgoztuk, a feladatot a mobilos nézettel egészítettük ki. A verseny fotója az eredeti forráscsomagból való, a három szerep képe saját rajz.
