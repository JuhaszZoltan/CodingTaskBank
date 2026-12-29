# Hegyi szálloda

**Haladó feladat: szálloda oldala szolgáltatásokkal, árkártyákkal és kérdezőfelülettel, amely az oldal újratöltése után is emlékszik.** Ajánlott idő: 100 perc.

A Kékhegy Szálló 1337 méter magasan várja a síelőket és a túrázókat. A látogatók kérdezhetnek is tőlük, de a félkész oldal egyelőre elnyeli a kérdést. Fejezd be úgy, hogy a kérdés az oldal újratöltése után is látszódjon!

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`index.html`](index.html) | a félkész oldal, benne megjegyzések jelölik a részeit |
| [`style.css`](style.css) | a stíluslap kész része: a háttérképek, a menüsáv és a kérdések színe; még nincs csatolva |
| [`data.js`](data.js) | az eddigi kérdések és válaszok, a legfrissebb az utolsó; még nincs csatolva |
| [`guided-tours.txt`](guided-tours.txt) | a hiányzó negyedik szolgáltatás szövege |
| [`evening.jpg`](images/evening.jpg), [`hotel.jpg`](images/hotel.jpg), [`bedroom.jpg`](images/bedroom.jpg), [`restaurant.jpg`](images/restaurant.jpg), [`ski-rental.jpg`](images/ski-rental.jpg), [`outside.jpg`](images/outside.jpg), [`valley.jpg`](images/valley.jpg) | az oldal képei |

## Követelmények

- A kapott `index.html` és `style.css` fájlt bővítsd. A saját szabályaid a stíluslap végére, a JavaScript egy új `script.js` fájlba kerüljön.
- A Bootstrap 5.3 a hivatalos CDN-ről már csatolva van. Amire van Bootstrap-osztály, azt azzal oldd meg. jQuery nem kell.
- Kiszolgáló sem kell: az oldal az `index.html` megnyitásával fut. Az adatok a `data.js` fájlban vannak, a fájl változói a `script.js`-ben is elérhetők, ha előbb csatolod.
- Eseményt `addEventListener` figyeljen. Üzenetet az oldalra írj, ne `alert` ablakba.
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát, és a böngésző konzolja is legyen üres.

## Feladatok

### Alapok

| # | feladat |
|---|---|
| 1. | A böngészőfülön a „Kékhegy Szálló” cím jelenjen meg! |
| 2. | Csatold a `style.css` fájlt úgy, hogy a szabályai felülírhassák a Bootstrapét! Amíg ez nincs meg, a menü és a fejléc fehér szövege nem látszik. |
| 3. | Az egész oldal sormagassága 1,7 legyen! |
| 4. | A „Menüpontok” szöveg helyére négyelemű felsorolás kerüljön (`navbar-nav`, `nav-item`, `nav-link`), a menüsáv bal oldalára igazítva: Rólunk, Szolgáltatások, Áraink, Kapcsolat. A linkek ugorjanak az oldal megfelelő részéhez! |

### Tartalom és megjelenés

| # | feladat |
|---|---|
| 5. | A „Rólunk” részben az üres `figure` elembe a `hotel.jpg` kép kerüljön, értelmes helyettesítő szöveggel, `figure-img` és `rounded` osztállyal, `hotel-photo` azonosítóval! A kép soha ne lógjon ki a szülőeleméből. |
| 6. | A `guided-tours.txt` alapján készítsd el a negyedik szolgáltatást, a többi alá, előtte ugyanolyan elválasztó vonallal! |
| 7. | A négy szolgáltatás gombjának felső margója 8 képpont legyen! |
| 8. | Az oldal minden gombjának 2 képpontos, folytonos szegélye legyen, a menüsáv háttérszínével! A színt a böngésző fejlesztői eszközével keresd meg, és egyetlen szabályt írj. |
| 9. | Az árkártyák `md` mérettől hármasával, kisebb kijelzőn egymás alatt álljanak, térközzel! |
| 10. | A `chat` osztályú elemen belüli kártyák belső margója 10 képpont legyen! Az árkártyákra ez ne vonatkozzon. |

### JavaScript

| # | feladat |
|---|---|
| 11. | Az oldal végén csatold a `data.js`, utána az új `script.js` fájlt! |
| 12. | Írd ki a `questions` tömb utolsó kérdését a `last-question`, a választ a `last-answer` elembe! |
| 13. | Ha a tömb üres, a kérdés helyén „Nincsenek kérdések.” álljon, a válasz helye maradjon üres! |
| 14. | Kérdés beküldésekor az oldal ne töltődjön újra! Üres mezőnél a `question-message` elemben ez jelenjen meg: „Kérjük, írja be a kérdését!” |
| 15. | Kitöltött mezőnél az új kérdés kerüljön a tömb végére „Még nem válaszoltunk rá.” válasszal, és azonnal látszódjon legutóbbi kérdésként! Az üzenet: „A kérdését megkaptuk, a munkatársunk hamarosan válaszol.” Az űrlap ürüljön ki. |
| 16. | A beküldött kérdést tárold a böngészőben (`localStorage`)! Ha van tárolt kérdés, az oldal megnyitásakor az jelenjen meg legutóbbiként. |

## Segítség

- A Bootstrap térközosztályai 8 képpontot is tudnak: a `2`-es érték 0,5rem.
- A tömb utolsó eleme: `questions.at(-1)`; üres tömbnél `undefined`.
- Ha a kiírás külön függvény, a megnyitáskor és a beküldéskor is ugyanazt hívhatod.
- A felhasználó szövegét `textContent`-tel írd ki, ne `innerHTML`-lel: így a beírt HTML szövegként jelenik meg, nem fut le.

## Minta

Így néz ki a kész oldal 1100 képpont szélesen:

![A kész oldal szélesen: esti fénykép a fejlécben, négy szolgáltatás képpel, kék háttér előtt három árkártya, alul a kérdezőfelület](images/preview-wide.png)

És így telefonon, 360 képpont szélesen; a hosszú oldal egymás utáni darabjai itt egymás mellett állnak:

![A kész oldal telefonon: a képek a szövegek fölött, az árkártyák egymás alatt](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A mintaképek nem részei az oldalnak.

## Ellenőrizd

| mit csinálsz | mi történjen |
|---|---|
| megnyitod az oldalt | az őrzött parkolóról szóló kérdés és a válasza látszik |
| kiüríted a `questions` tömböt | „Nincsenek kérdések.” |
| beküldöd: „Van medence?” | ez lesz a legutóbbi kérdés, a válasza: „Még nem válaszoltunk rá.” |
| újratöltöd az oldalt | továbbra is a „Van medence?” látszik |
| beküldöd: `<b>Van wifi?</b>` | a jelek is látszanak, a szöveg nem félkövér |

Ha tiszta lappal kezdenél, a fejlesztői eszköz konzoljába írd be: `localStorage.clear()`.

## Forrás

> A 2022. májusi emelt szintű informatikai ismeretek érettségi 3. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_emelt/e_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, a kódot korszerűsítettük, kiszolgáló már nem kell hozzá. A képek az eredeti forráscsomagból valók, a kérdéseket mi írtuk.
