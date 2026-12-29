# Rubik-kocka

**Középhaladó feladat: ismertető oldal ismétlődő háttérképpel, felső indexszel, több bekezdéses listával és telefonos nézettel.** Ajánlott idő: 60 perc.

Egy logikai játékokról szóló honlapra készül a Rubik-kocka oldala. A szöveg és a két rajz megvan, a stíluslap eleje is. Írd meg a HTML-t, és fejezd be a CSS-t!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal teljes szövege, formázás nélkül |
| [`style.css`](style.css) | a stíluslap eleje, ezt bővítsd |
| [`cube.svg`](images/cube.svg) | a színes kocka, ez lesz a háttérkép |
| [`sketch.svg`](images/sketch.svg) | a vonalas rajz a címhez |

## Követelmények

- Az oldal az `index.html` fájlba kerüljön, a `style.css` mellé. A képek maradjanak az `images` mappában.
- A megjelenést csak a stíluslap adja: a HTML-ben ne legyen `style` attribútum.
- A HTML és a CSS is menjen át hiba nélkül a W3C ellenőrzőjén ([HTML](https://validator.w3.org/#validate_by_upload), [CSS](https://jigsaw.w3.org/css-validator/#validate_by_upload)).

## Feladatok

### HTML

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a `viewport` be van állítva. A böngészőfülön a „Rubik-kocka” szöveg áll, a stíluslap csatolva van. |
| 2. | Az oldal tetején `header` elem legyen, benne a `sketch.svg` és mellette a „Rubik-kocka” egyes szintű címsor! A kép azonosítója `title-image`, a helyettesítő szövege írja le a képet, és ha fölé viszed az egeret, a „Rubik-kocka” felirat jelenjen meg! |
| 3. | A többi szöveg a `main` elembe kerüljön. A „Variációk száma” és a „Kirakási módszerek” kettes szintű címsor, mindkettő a saját `section` elemében. |
| 4. | A variációk száma mellett a hatvány kitevője felső index legyen: 43 · 10¹⁸! |
| 5. | A másodpercenkénti forgatásról szóló bekezdés a `fact`, a „Variációk száma” szakasza a `right` osztályt kapja! |
| 6. | A három kirakási módszer számozatlan lista legyen! Minden listaelemben két bekezdés áll: a módszer neve és alatta a leírása. A leírások is `fact` osztályúak. |

### CSS

| # | feladat |
|---|---|
| 7. | A szöveg színe `#443502` legyen! |
| 8. | Az oldal háttere a `cube.svg`: a jobb szélen, egymás alatt ismétlődve, 70 képpont szélesen! A szöveg ne csússzon a kockák alá: jobb oldalon 95 képpont belső margó kell. |
| 9. | A `title-image` kép 150 képpont magas legyen, torzítás nélkül! |
| 10. | A bekezdések külső margója minden oldalon 5 képpont. |
| 11. | A `right` osztályú szakasz címsora és bekezdései jobbra igazítottak. |
| 12. | A `fact` osztályú bekezdések háttere fehér, a szövegük dőlt. |
| 13. | A lista jele négyzet. A módszerek neve félkövér, a leírásuk nem. |

### Telefonon

| # | feladat |
|---|---|
| 14. | Legfeljebb 600 képpont szélesen tűnjön el a háttérkép, és a jobb oldali belső margó is legyen 15 képpont! |
| 15. | Ugyanitt a kép és a cím egymás alá, középre kerüljön, a jobbra igazított szakasz pedig balra! |

## Segítség

- A stíluslapban már van egy szabály, amely minden bekezdést sorkizárttá tesz. Ezért kevés, ha csak a `section` kap jobbra igazítást: a benne lévő `p` elemekre is kell szabály.
- A félkövér betű öröklődik: ha a listaelemnek adod, a leírásnál vissza kell állítani.
- A telefonos szabályok a stíluslap végére kerüljenek, különben a korábbiak felülírják őket.

## Minta

Így néz ki a kész oldal 1000 képpont szélesen:

![A kész oldal szélesen: jobb szélen egymás alatt színes kockák, fent a rajz és a cím, alattuk a szöveg](images/preview-wide.png)

És így 360 képpont szélesen:

![A kész oldal telefonon: nincs háttérkép, a rajz és a cím középen, egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A két mintakép nem része az oldalnak.

## Forrás

> A 2017. májusi középszintű informatika ismeretek érettségi 4. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017tavasz_kozep/k_infoism_17maj_fl.pdf). A szöveget újraírtuk, a két kocka saját rajz, a feladatot a mobilos nézettel egészítettük ki.
