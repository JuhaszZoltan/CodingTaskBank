# Erdei vasút

**Középhaladó feladat: legördülő listák feltöltése tömbből, menetidő és jegyár számítása, a megállók kiírása mindkét irányban.** Ajánlott idő: 60 perc.

A Vadgesztenye Erdei Vasút kisvonata a völgyből a kilátóig jár. Az oldalon az utas kiválasztja, hol száll fel és hol le, és megtudja, meddig tart az út, mennyibe kerül, és mely megállókon halad át. Az oldal és az adatok készen vannak, a működés hiányzik.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal, a két `script` elemmel együtt; ne változtasd meg |
| [`style.css`](style.css) | a kész stíluslap, benne az `error` osztály |
| [`data.js`](data.js) | a `stops` tömb: a nyolc megálló sorrendben |

A `stops` tömb egy eleme így néz ki: `{ name: "Kőhíd", minute: 12 }`. A `minute` azt mondja meg, hány perccel a völgyi indulás után ér oda a vonat. Lefelé ugyanannyi ideig megy, mint fölfelé.

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `planner` | az űrlap |
| `from`, `to` | a két legördülő lista, egyelőre üres |
| `message` | üres bekezdés az üzenetnek |
| `result` | az eredmény szakasza, a `hidden` attribútum rejti el |
| `duration`, `price` | a menetidő és a jegyár |
| `stops` | a megállók számozott felsorolása |

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé.
- Üzenetet az oldalra írj, ne felugró ablakba (`alert`).
- A böngésző konzolján ne legyen hibaüzenet.
- A megállók neve és száma ne szerepeljen a `script.js`-ben: ha a `data.js`-be új megálló kerül, a program átírás nélkül működjön vele!

## Feladatok

### Az űrlap

| # | feladat |
|---|---|
| 1. | Töltsd fel mindkét legördülő listát a `stops` tömbből! Az elemek értéke (`value`) a megálló sorszáma a tömbben, a szövege a neve legyen. |
| 2. | Betöltéskor az első listában az első, a másodikban az utolsó megálló legyen kiválasztva! |
| 3. | Az űrlap elküldésekor számolj, és az oldal ne töltődjön újra! |
| 4. | Ha a két megálló azonos, ez jelenjen meg `error` osztállyal: „Két különböző megállót válassz!” Ilyenkor az eredmény szakasza ne látszódjon! Ha a következő választás jó, az üzenet tűnjön el. |

### Az eredmény

| # | feladat |
|---|---|
| 5. | Számold ki a menetidőt! Lefelé se legyen negatív. |
| 6. | A menetidő kiírására írj `formatDuration` nevű függvényt! 60 perc alatt így írja ki: „32 perc”, attól fölfelé így: „1 óra 8 perc”. |
| 7. | A jegy alapára 300 Ft, és ehhez megállónként 200 Ft jön. A Kőhídtól a Forrásházig két megálló a távolság, ez 700 Ft. Egy jegy legfeljebb 1300 Ft. A számítást `getPrice` nevű függvény végezze! |
| 8. | Írd ki a felsorolásba az érintett megállókat, a két végpontot is, **az utazás sorrendjében**! A korábbi keresés megállói ne maradjanak ott. |
| 9. | Tedd láthatóvá az eredmény szakaszát! |

## Minta

Lefelé, a Sziklakaputól a Bükkösig:

![A kész oldal: Sziklakapu és Bükkös között 32 perc, 900 Ft, négy megálló fordított sorrendben](images/preview.png)

## Ellenőrizd

| honnan | hová | menetidő | jegyár | kiírt megállók |
|---|---|---|---|---|
| Völgykapu | Kilátó | 1 óra 8 perc | 1300 Ft | 8 |
| Kőhíd | Forrásház | 18 perc | 700 Ft | 3 |
| Malomrét | Völgykapu | 7 perc | 500 Ft | 2 |
| Völgykapu | Őzlegelő | 41 perc | 1300 Ft | 6 |
| Kilátó | Malomrét | 1 óra 1 perc | 1300 Ft | 7 |
| Bükkös | Bükkös | hibaüzenet | | |

## Forrás

Az ötlet a 2017. októberi emelt szintű informatika ismeretek érettségi 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_emelt/e_infoism_17okt_fl.pdf). A szöveget, a vasutat és az adatokat kitaláltuk; a HTML- és CSS-részt készen adjuk, a jegyárat és a megállók listáját mi tettük hozzá.
