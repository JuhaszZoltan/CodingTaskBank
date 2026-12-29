# Háromszögszámok

**Középhaladó feladat: ciklusok, saját függvények és két ellenőrzött űrlap egy matematikai érdekességhez.** Ajánlott idő: 60 perc.

Egy, három, hat, tíz: ennyi kavicsból lehet szabályos háromszöget kirakni. Az oldal elmagyarázza, mik a háromszögszámok, de számolni még nem tud. Írd meg hozzá a JavaScriptet!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal két űrlappal |
| [`style.css`](style.css) | a kész stíluslap, benne az `error` osztály |

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `numbers` | üres bekezdés az első 50 számnak |
| `calculator`, `index` | az első űrlap és a sorszám mezője |
| `result`, `triangle` | az eredmény és a kirajzolt háromszög helye |
| `checker`, `number` | a második űrlap és a vizsgált szám mezője |
| `answer` | a válasz helye |

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé. A HTML-ben csak a `script` elemet kell hozzáadnod.
- Eseményt `addEventListener` figyeljen. Üzenetet az oldalra írj, ne `alert` ablakba.
- A böngésző konzolján ne legyen hibaüzenet.
- A képlet a kódban egyszer szerepeljen, a `triangular` függvényben!

## Feladatok

### Az első ötven

| # | feladat |
|---|---|
| 1. | Csatold a `script.js` fájlt az `index.html` végén, a `body` lezárása előtt! |
| 2. | Írj `triangular` nevű függvényt, amely megadja az `n`-edik háromszögszámot: `n · (n + 1) / 2`! |
| 3. | A `numbers` elembe írd ki az első 50 háromszögszámot, vesszővel és szóközzel elválasztva! Az utolsó után ne legyen vessző. |

### Számítás

| # | feladat |
|---|---|
| 4. | Az első űrlap beküldésekor az oldal ne töltődjön újra! |
| 5. | Ha a sorszám üres, nem egész, vagy nem 1 és 99 közötti, a `result` elemben `error` osztállyal ez álljon: „1 és 99 közötti egész számot írj be!” A korábban kirajzolt háromszög tűnjön el! |
| 6. | Jó adatnál ez jelenjen meg, hibaosztály nélkül: „A(z) 6. háromszögszám: 21”. |
| 7. | Ha a sorszám legfeljebb 12, a `triangle` elembe rajzold ki a háromszöget: az első sorban egy `●` jel, a másodikban kettő, és így tovább, szóközzel elválasztva! Nagyobb számnál maradjon üres! |

### Háromszögszám-e?

| # | feladat |
|---|---|
| 8. | A második űrlapnál 1 és 1000000 közötti egész számot fogadj el! Hibánál az `answer` elemben `error` osztállyal ez álljon: „1 és 1000000 közötti egész számot írj be!” |
| 9. | Írj `findIndex` nevű függvényt: ha a kapott szám háromszögszám, a sorszámát adja vissza, különben nullát! |
| 10. | Az eredmény „Igen, ez a(z) 6. háromszögszám.” vagy „Nem háromszögszám.” legyen! |

## Segítség

- A `●` jelek sora: `Array(3).fill("●").join(" ")`. A `pre` elemben a `\n` új sort kezd, a középre igazítás már kész.
- A `findIndex` addig növelje a sorszámot, amíg a háromszögszám kisebb a keresettnél. A ciklus után már csak egy összehasonlítás kell.
- Az üres mező értéke üres szöveg, amelyből a `Number` nullát csinál. Az egész számot a `Number.isInteger` ismeri fel.

## Minta

Az oldal a 6 és az 1000 beírása után:

![A kész oldal: az első ötven szám, alatta a hatodik háromszögszám pöttyökből kirakva, és a válasz: az 1000 nem háromszögszám](images/preview.png)

## Ellenőrizd

Az első ötven szám közül az utolsó az 1275.

| sorszám | eredmény | rajz |
|---|---|---|
| 1 | A(z) 1. háromszögszám: 1 | egy pötty |
| 12 | A(z) 12. háromszögszám: 78 | 12 sor |
| 99 | A(z) 99. háromszögszám: 4950 | nincs |
| üres, 0, 100 vagy 2,5 | hibaüzenet | nincs |

| szám | válasz |
|---|---|
| 1 | Igen, ez a(z) 1. háromszögszám. |
| 5050 | Igen, ez a(z) 100. háromszögszám. |
| 1000 | Nem háromszögszám. |
| 0 | hibaüzenet |

## Forrás

> A 2019. májusi emelt szintű informatika ismeretek érettségi 4. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_emelt/e_infoism_19maj_fl.pdf). Az oldal szövegét újraírtuk, a hangsúlyt a JavaScriptre tettük; a kirajzolás és a visszafelé keresés új.
