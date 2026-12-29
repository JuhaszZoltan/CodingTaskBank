# Nyomtatás

**Középhaladó feladat Bootstrap 5-tel: hivatkozások és képek a kész oldalba, a rács átállítása, űrlap és árszámítás JavaScripttel.** Ajánlott idő: 75 perc.

Egy nyomdamúzeum oldala bemutatja a nyomtatási eljárásokat, de félbemaradt: hiányoznak a képek, a hivatkozások és a plakátok árát számoló rész. Fejezd be!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal |
| [`style.css`](style.css) | a félkész stíluslap |
| [`script.js`](script.js) | a félkész számítás |
| [`texts.txt`](texts.txt) | a hivatkozások címe, a képek felirata és az új rész szövege, `UTF-8` kódolással |
| [`letters.jpg`](images/letters.jpg) | a fejléc háttere |
| [`hand-typesetting.jpg`](images/hand-typesetting.jpg), [`offset-press.jpg`](images/offset-press.jpg), [`press-console.jpg`](images/press-console.jpg) | képek a szövegbe |

## Követelmények

- A kapott oldalt javítsd és egészítsd ki, ne kezdd újra!
- A **Bootstrap 5.3** csatolása kész. Az oldal a hivatalos CDN-ről tölti be, ezért internetkapcsolat kell hozzá.
- Amire van Bootstrap-osztály, azt azzal oldd meg! Saját médialekérdezést ne írj.
- A HTML-ben ne legyen `onclick` vagy `onsubmit` attribútum, az eseményre a `script.js`-ben iratkozz fel.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is maradjon üres.

## Feladatok

### Az oldal feje

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a böngészőfülön „A nyomtatás története” áll. |
| 2. | Csatold a `style.css`-t a Bootstrap stíluslapja **után**, a `script.js`-t pedig a `body` végén! |

### Hivatkozások és képek

| # | feladat |
|---|---|
| 3. | Johannes Gutenberg, Alois Senefelder és William Henry Fox Talbot neve legyen új lapon nyíló hivatkozás! |
| 4. | A kézi szedés képe a „Magasnyomtatás”, az ofszetgépé a „Síknyomtatás”, a vezérlőpulté a „Digitális nyomtatás” rész végére kerüljön, `img-thumbnail` osztállyal! A felirat akkor is jelenjen meg, ha a kép nem tölthető be, és akkor is, ha az egér a kép fölött van. |

### Plakátnyomtatás

| # | feladat |
|---|---|
| 5. | A második sor két oszlopa mellé kerüljön egy harmadik, és mindhárom egyforma széles legyen! Az új rész felépítése ugyanolyan, mint a többié (`section`, benne `panel`), a szövegét a `texts.txt`-ben találod. |
| 6. | Készíts benne `poster-form` azonosítójú űrlapot Bootstrap-formázással! Két szám típusú mező kell bele, `width` és `height` azonosítóval, és egy lenyíló lista, `paper` azonosítóval. Mindegyikhez tartozzon `label`! |
| 7. | A két szám kötelező. A szélesség 50 és 1000, a magasság 50 és 1400 mm között lehet, az alapérték az A3-as lapé: 297 és 420. |
| 8. | A lista értékei (`value`) a papírok árai legyenek! Alapból a matt, vastag papír legyen kiválasztva. |
| 9. | Az űrlap alá zöld Bootstrap-üzenetdoboz (`alert`) kerüljön `result` azonosítóval! Ebben lesz a terület, a papír ára és a fizetendő összeg; mindhárom szám helyére külön azonosítójú elem kell. A doboz induláskor ne látszódjon (`hidden`)! |

### Saját CSS

| # | feladat |
|---|---|
| 10. | A fejléc háttere a `letters.jpg` legyen, a címe félkövér és csupa nagybetűs, 6 képpont betűközzel, legalább 2,5rem méretben! |
| 11. | A `panel` dobozokban a linkek félkövérek és `#7a2e12` színűek. Ha az egér a linken van, a háttér és a szöveg színe cseréljen helyet: fehér betű, `#7a2e12` háttér. |

### JavaScript

| # | feladat |
|---|---|
| 12. | A `calculate` függvény most rögzített számokkal dolgozik. Írd át úgy, hogy a méretet és az árat az űrlapból olvassa ki! |
| 13. | Az eredmény a konzol helyett a `result` dobozba kerüljön, és a doboz váljon láthatóvá! A terület egy tizedesjeggyel, az összeg egész forintra kerekítve jelenjen meg. |
| 14. | A számítás az űrlap elküldésekor fusson le, és az oldal ne töltődjön újra! |

> **Tipp:** egy szám magyar formában, legfeljebb egy tizedesjeggyel: `area.toLocaleString("hu-HU", { maximumFractionDigits: 1 })`.

## Minta

A kész oldal 1100 képpont szélesen, egy kiszámolt árral:

![A kész oldal szélesen: a fejlécben ólombetűk, alatta két sorban három-három oszlop, a hatodikban az árszámító űrlap](images/preview-wide.png)

És 360 képpont szélesen:

![A kész oldal telefonon: a hat rész egymás alatt](images/preview-narrow.png)

A két mintakép nem része az oldalnak.

## Ellenőrizd

| szélesség | magasság | papír | terület | fizetendő |
|---|---|---|---|---|
| 297 | 420 | matt, vastag | 12,5 dm² | 399 Ft |
| 297 | 420 | kreatív karton | 12,5 dm² | 811 Ft |
| 500 | 700 | matt fotó | 35 dm² | 1575 Ft |
| 210 | 297 | fényes fotó | 6,2 dm² | 299 Ft |
| 20 | 420 | bármelyik | az űrlap nem küldhető el | |

## Forrás

A 2020. májusi középszintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_kozep/k_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük. A képek az eredeti forráscsomagból valók.
