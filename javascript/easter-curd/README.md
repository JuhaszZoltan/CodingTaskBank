# Sárgatúró

**Kezdő feladat: egy recept hozzávalóinak átszámítása, eseménykezeléssel, saját függvénnyel és hibás adat jelzésével.** Ajánlott idő: 45 perc.

A sárgatúró receptje mindig pont nem annyi főre szól, ahányan vagytok. Az oldal kész, de a mennyiségek helyén kérdőjel áll. Írd meg hozzá a JavaScriptet, hogy a létszám változtatására azonnal átszámolja a hozzávalókat!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a kész oldal; csak a `script` elemet kell hozzáadnod |
| [`style.css`](style.css) | a kész stíluslap, benne az `error` osztály |

Az oldal elemei, amelyekre szükséged lesz:

| azonosító | mi ez |
|---|---|
| `people` | a létszám mezője, induláskor 4 |
| `message` | üres bekezdés az üzeneteknek |
| `milk`, `eggs`, `sugar` | a tej, a tojás és a cukor mennyisége |
| `cartons` | hány doboz tejet kell venni |

Egy főre **0,25 liter tej, 2 tojás és 1 evőkanál cukor** kell.

## Követelmények

- A kódod egy új fájlba, a `script.js`-be kerüljön, az `index.html` mellé.
- Üzenetet az oldalra írj, ne felugró ablakba (`alert`).
- A böngésző konzolján ne legyen hibaüzenet.

## Feladatok

### Számolás

| # | feladat |
|---|---|
| 1. | Csatold a `script.js` fájlt az `index.html` végén, a `body` lezárása előtt! |
| 2. | Írj `update` nevű függvényt! Olvassa ki a létszámot, alakítsa számmá, és írja ki a három hozzávaló mennyiségét! |
| 3. | A függvény az oldal betöltésekor is fusson le, hogy induláskor se kérdőjelek látszódjanak! |
| 4. | Ha a mező értéke változik, a mennyiségek azonnal, gombnyomás nélkül frissüljenek (`input` esemény)! |
| 5. | A tej mennyisége magyar írásmóddal, **tizedesvesszővel** jelenjen meg! Segít a `toLocaleString("hu-HU")`. |
| 6. | Írd ki, hány egyliteres doboz tejet kell venni! Csak egész dobozt adnak, tehát felfelé kell kerekíteni. |

### Üzenetek

| # | feladat |
|---|---|
| 7. | Ha a létszám kisebb 1-nél, nagyobb 12-nél, vagy üres a mező, az üzenet helyén ez álljon: „1 és 12 közötti számot adj meg!” Az üzenet az `error` osztályt kapja, a négy mennyiség helyére pedig gondolatjel (–) kerüljön! |
| 8. | 8 főnél nagyobb, de még érvényes létszámnál ez az üzenet jelenjen meg, `error` osztály nélkül: „Két részletben főzd, hogy ne égjen le!” |
| 9. | Ha a hibás adatot kijavítják, tűnjön el a hibaüzenet és a pirossága is! |

## Minta

Az oldal, ha hat főre készül:

![A kész oldal hat főnél: 1,5 liter tej, 12 tojás, 6 evőkanál cukor, 2 doboz tej](images/preview.png)

## Ellenőrizd

| létszám | tej | tojás | cukor | doboz | üzenet |
|---|---|---|---|---|---|
| 1 | 0,25 | 2 | 1 | 1 | – |
| 4 | 1 | 8 | 4 | 1 | – |
| 5 | 1,25 | 10 | 5 | 2 | – |
| 8 | 2 | 16 | 8 | 2 | – |
| 9 | 2,25 | 18 | 9 | 3 | két részletben |
| 12 | 3 | 24 | 12 | 3 | két részletben |
| 0, 13 vagy üres | – | – | – | – | hibaüzenet |

## Forrás

Az ötlet a 2018. májusi emelt szintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_emelt/e_infoism_18maj_fl.pdf). A szöveget, az adatokat és az oldalt átdolgoztuk; a HTML- és CSS-részt készen adjuk.
