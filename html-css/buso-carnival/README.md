# Busójárás

**Kezdő feladat: kész szövegből szabályos HTML-oldal, két lebegtetett képpel és egy kiegészítendő stíluslappal.** Ajánlott idő: 45 perc.

Farsang végén Mohács utcáin szarvas, szőrös alakok kerepelnek: jönnek a busók. Készíts róluk egyoldalas ismertetőt! A szöveg, a képek és a stíluslap nagy része kész, neked az oldalt kell felépítened, és a stíluslap hiányait pótolnod.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal minden szövege, `UTF-8` kódolással; az utolsó sor egy webcím |
| [`style.css`](style.css) | a stíluslap, amelyet a 13. feladattól egészítesz ki |
| [`buso.svg`](images/buso.svg), [`jankele.svg`](images/jankele.svg) | a két kép |
| [`mark.svg`](images/mark.svg) | a felsorolás jele |

## Követelmények

- Az oldal neve `index.html`, mellette van a `style.css` és az `images` mappa.
- Formázás csak a stíluslapban legyen, a HTML-ben ne.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát.

## Feladatok

### Az oldal szerkezete

| # | feladat |
|---|---|
| 1. | Hozd létre az oldalt! A nyelve magyar, a kódolása UTF-8, és legyen benne a mobilos nézethez szükséges `viewport` beállítás. |
| 2. | A böngészőfülön a „Busójárás” szöveg jelenjen meg! Csatold a stíluslapot! |
| 3. | Az oldal három részből álljon: fejléc (`header`), fő tartalom (`main`) és lábléc (`footer`). A szövegfájl utolsó két sora a láblécbe kerül. |
| 4. | A fejlécben egyes szintű címsor legyen a „Busójárás Mohácson”, alatta navigációs elem (`nav`) két linkkel: „Kik járnak ott?” és „Hol nézz körül?”. |
| 5. | A fő tartalom a bevezető bekezdéssel kezdődjön, utána két szakasz (`section`) jöjjön, `people` és `sights` azonosítóval! Mindkettő címe kettes szintű címsor. A menü linkjei ezekre a szakaszokra ugorjanak! |

### A tartalom

| # | feladat |
|---|---|
| 6. | Az első szakasz szövegét tagold bekezdésekre, a szövegfájl sorai szerint! |
| 7. | A busó képe a busóról szóló bekezdés **elé**, a jankeléé a jankeléről szóló elé kerüljön! Mindkettő `figure` elemben legyen, képaláírással. Az aláírások a szövegfájlban a saját bekezdésük alatt vannak. |
| 8. | Mindkét képnek írj olyan helyettesítő szöveget, amely leírja, mi látszik rajta! |
| 9. | A busó `figure` eleme a `left`, a jankeléé a `right` osztályt kapja! |
| 10. | A mondában az öreg sokác tanácsa (a „Faragjatok” szótól a „vihart!”-ig) idézet: jelöld a `q` elemmel! Idézőjelet ne gépelj, azt a böngésző teszi ki. |
| 11. | A „hat napon át” legyen fontos kiemelés (`strong`)! A három látnivaló felsorolás legyen, a helyek neve a kettősponttal együtt szintén `strong`. |
| 12. | A láblécben az „UNESCO” szó legyen link a szövegfájl végén lévő címre, és új lapon nyíljon meg! |

### A stíluslap

| # | feladat |
|---|---|
| 13. | Az oldal háttérszíne `#fdf3e3` legyen! |
| 14. | A `h1` szabálya vonatkozzon a kettes szintű címsorokra is! Ne másold le, a szelektort egészítsd ki! |
| 15. | A `right` osztályú elem a jobb oldalon lebegjen! A `left` mintájára dolgozz. |
| 16. | A felsorolás jele a `mark.svg` kép legyen! |
| 17. | A `sights` azonosítójú szakasz mindig a lebegő képek alatt kezdődjön! |
| 18. | Legfeljebb 600 képpont széles ablakban a két kép ne lebegjen: teljes szélességben, a szöveg fölött álljon, oldalsó margó nélkül! |

## Minta

Így néz ki a kész oldal 1000 képpont szélesen:

![A kész oldal szélesen: a busó képe balra, a jankeléé jobbra lebeg, a szöveg körülöttük folyik](images/preview-wide.png)

És így 360 képpont szélesen:

![A kész oldal telefonon: a képek teljes szélességben, a szöveg fölött állnak](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A két mintakép nem része az oldalnak.

## Forrás

Az ötlet a 2019. októberi középszintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_kozep/k_infoism_19okt_fl.pdf). A szöveget, a képeket és a kért formázást átdolgoztuk, a feladatot a mobilos nézettel egészítettük ki.
