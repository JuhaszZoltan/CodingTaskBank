# Búbos banka

**Alapvizsga-szintű feladat: ismertető oldal lebegtetett képekkel, összevont cellás táblázattal és saját stíluslappal, telefonra is.** Ajánlott idő: 60 perc.

A búbos banka az egyik legfeltűnőbb madarunk, mégis kevesen látták élőben. Egy madarász szakkör egyoldalas ismertetőt kér róla, amely telefonon is olvasható. A szöveget és a rajzokat megkapod, a HTML és a CSS a te dolgod.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal minden szövege, `UTF-8` kódolással; az „Adatok” rész a táblázat tartalma |
| [`hoopoe.svg`](images/hoopoe.svg), [`chicks.svg`](images/chicks.svg) | a madár és a fiókák képe |

## Követelmények

- A főmappában `index.html`, a `css` mappában `style.css`, az `images` mappában a két kép legyen.
- Keretrendszert ne használj, és formázás csak a stíluslapban legyen.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát.

## Feladatok

### HTML

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a `viewport` be van állítva. A böngészőfülön a „Búbos banka” szöveg áll, a stíluslap csatolva van. |
| 2. | A tartalom `main`, a „Bővebben” kezdetű sor `footer` elemben legyen! |
| 3. | A „Búbos banka” egyes, a „Leírás”, a „Költés” és az „Adatok” kettes szintű címsor. A három rész külön `section` elembe kerüljön, a szövegük bekezdésekbe! |
| 4. | A „Leírás” címsora után a `hoopoe.svg`, a „Költés” címsora után a `chicks.svg` álljon, értelmes helyettesítő szöveggel! Az első kép a `left`, a második a `right` osztályt kapja. |
| 5. | A „büdös bankának” szavak fontos kiemelést (`strong`) kapjanak! |
| 6. | Az „Adatok” részben készíts két oszlopos, tizenegy soros táblázatot! A „Rendszertan”, a „Méretek” és a „Szaporodás” fejléccella (`th`), amely mindkét oszlopot átfogja. A többi sorban a kettőspont előtti rész az első, az utána lévő a második cella; a kettőspont elmarad. |
| 7. | A rendszertani sorokban a latin név új sorba kerüljön, zárójel nélkül, hangsúlyos (`em`) kiemeléssel! |
| 8. | A láblécben az egyesület neve legyen link a szövegfájl végén álló címre, és új lapon nyíljon meg! |

### CSS

| # | feladat |
|---|---|
| 9. | A szövegszín `#2b2118`, a háttér `#e8f0e4`, a betűtípus Verdana, megfelelő tartalékkal, a sormagasság 1,6. |
| 10. | A `main` háttere fehér, a belső margója 20 képpont. Legfeljebb 900 képpont széles, és vízszintesen középen áll. |
| 11. | A címsorok színe `#a4521c`. Az egyes szintű középre igazított, a kettes szintűek alatt 2 képpontos, folytonos, `#d98a4e` színű vonal van. |
| 12. | A képek kitöltik a rendelkezésre álló szélességet, és 1 képpontos, `#2b2118` színű szegélyük van. |
| 13. | A táblázat teljes szélességű. A cellák szegélye 1 képpontos, `#d98a4e` színű, a szomszédos szegélyek összevonva; a cellák belső margója 8 képpont. |
| 14. | A fejléccellák háttere `#a4521c`, a szövegük fehér. |
| 15. | A lábléc szövege középre igazított, és kisebb a többinél (`0.85rem`). |

### Szélesebb képernyőn

| # | feladat |
|---|---|
| 16. | 600 képponttól a képek 220 képpont szélesek, a `left` osztályú balra, a `right` osztályú jobbra lebeg. A szöveg felőli oldalukon 20, alul 12 képpont margó legyen! |
| 17. | Egyik szakasz se csússzon a másik lebegő képe mellé, akkor sem, ha a szöveg rövidebb a képnél! |
| 18. | 600 képponttól a táblázat 70% széles, és középen áll. |

## Minta

Így néz ki a kész oldal 1000 képpont szélesen:

![A kész oldal szélesen: az első kép balra, a második jobbra lebeg, alattuk középen a táblázat](images/preview-wide.png)

És így 360 képpont szélesen:

![A kész oldal telefonon: minden egymás alatt, a képek teljes szélességben](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A két mintakép nem része az oldalnak.

## Forrás

Az ötlet a 2018. májusi középszintű informatika ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_kozep/k_infoism_18maj_fl.pdf). A szöveget, a képeket és a kért formázást átdolgoztuk, a feladatot a mobilos nézettel egészítettük ki.
