# Tevék és struccok

**Kezdő feladat: fejtörő két beviteli mezővel, feltételekkel, a tippek számlálásával és pontos visszajelzéssel.** Ajánlott idő: 45 perc.

Egy oázisban tevék és struccok isznak. Összesen 23 fejük és 62 lábuk van. Hány teve és hány strucc van ott? A fejtörő oldala kész, de a gomb még nem csinál semmit. Írd meg hozzá a JavaScriptet úgy, hogy a rossz tippre ne csak azt mondja, hogy rossz, hanem azt is, miért!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal; csak a `script` elemet kell hozzáadnod |
| [`style.css`](style.css) | a kész stíluslap, benne az `error` és a `success` osztály |
| [`oasis.png`](images/oasis.png), [`desert.jpg`](images/desert.jpg) | az oldal képei |

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `camels`, `ostriches` | a tevék és a struccok számának mezője |
| `guess` | a „Tippelek” gomb |
| `message` | üres bekezdés az üzeneteknek |
| `count` | a tippek száma, induláskor 0 |

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé.
- Üzenetet az oldalra írj, ne felugró ablakba (`alert`).
- A böngésző konzolján ne legyen hibaüzenet.
- A 23 és a 62 a kódban egyszer szerepeljen, beszédes nevű állandóban (`const`)!
- A megoldást (hány teve, hány strucc) ne írd bele a kódba: a program a tippből számolja ki a fejek és a lábak számát, és azt vizsgálja!

## Feladatok

### Hibás adat

| # | feladat |
|---|---|
| 1. | Csatold a `script.js` fájlt az `index.html` végén, a `body` lezárása előtt! A „Tippelek” gombra kattintva fusson le egy `check` nevű függvény! |
| 2. | Ha bármelyik mező üres, ez jelenjen meg `error` osztállyal: „Mindkét mezőbe írj számot!” |
| 3. | Ha bármelyik szám negatív, ez jelenjen meg `error` osztállyal: „Negatív számú állat nincs.” |

### A tipp értékelése

| # | feladat |
|---|---|
| 4. | Minden érvényes tippnél nőjön eggyel a tippek száma! A hibás adat nem számít tippnek. |
| 5. | Számold ki, hány feje és hány lába lenne a tippben szereplő állatoknak! |
| 6. | Ha a fejek száma nem jó: „Ez 20 fej, de 23 kell.” (A 20 helyén a kiszámolt érték áll.) |
| 7. | Ha a fejek száma jó, de a láb túl sok: „A fejek száma jó, de ez 70 láb: túl sok a teve.” Ha túl kevés: „A fejek száma jó, de ez csak 54 láb: túl kevés a teve.” |
| 8. | Ha minden egyezik, `success` osztállyal ez jelenjen meg: „Helyes! … teve és … strucc.” A pontok helyén a két szám áll. Ezután a gombra már ne lehessen kattintani! |
| 9. | Minden üzenetnek csak a saját osztálya legyen: egy hibaüzenet után a következő tipp visszajelzése ne maradjon piros! |

## Minta

Az oldal egy rossz tipp után:

![A kész oldal: 12 teve és 11 strucc esetén a fejek száma jó, de 70 láb túl sok](images/preview.png)

## Ellenőrizd

Az oldal betöltése után, ebben a sorrendben:

| teve | strucc | üzenet | tippek száma |
|---|---|---|---|
| 5 | üres | Mindkét mezőbe írj számot! | 0 |
| -3 | 26 | Negatív számú állat nincs. | 0 |
| 10 | 10 | Ez 20 fej, de 23 kell. | 1 |
| 12 | 11 | A fejek száma jó, de ez 70 láb: túl sok a teve. | 2 |
| 4 | 19 | A fejek száma jó, de ez csak 54 láb: túl kevés a teve. | 3 |

A helyes választ neked kell megtalálnod.

## Forrás

Az ötlet a 2018. októberi emelt szintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_emelt/e_infoism_18okt_fl.pdf). A szöveget, a számokat és az oldalt lecseréltük; a HTML- és CSS-részt készen adjuk, a visszajelzést bővítettük. A képek az eredeti forráscsomagból valók.
