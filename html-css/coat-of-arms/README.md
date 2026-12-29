# Címertan

**Alapvizsga-szintű feladat: listák, lábjegyzet és osztályokkal színezett kártyák saját CSS-sel, telefonos elrendezéssel.** Ajánlott idő: 60 perc.

Miért van minden címeren élénk piros, kék és arany? És hogyan nyomtatták ezt ki színes festék nélkül? Készíts oldalt a címertan alapjairól! A nehezebb része a hét egyforma kártya, amelyek csak a színükben különböznek.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal minden szövege, `UTF-8` kódolással; a kártyák szövegénél a harmadik sor a kártya színe, ez nem jelenik meg az oldalon |
| [`full-arms.svg`](images/full-arms.svg) | egy címer, számozott részekkel |
| [`gold.svg`](images/gold.svg), [`silver.svg`](images/silver.svg), [`red.svg`](images/red.svg), [`blue.svg`](images/blue.svg), [`green.svg`](images/green.svg), [`purple.svg`](images/purple.svg), [`black.svg`](images/black.svg) | a hét máz vonalkázása: arany, ezüst, vörös, kék, zöld, bíbor, fekete |
| [`background.svg`](images/background.svg) | az oldal háttérmintája |

## Követelmények

- A főmappában `index.html`, a `css` mappában `style.css`, az `images` mappában a képek legyenek.
- Keretrendszert ne használj, és formázás csak a stíluslapban legyen.
- Ami a hét kártyában közös, azt a stíluslapban **egyszer** írd le!
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát.

## Feladatok

### HTML

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a `viewport` be van állítva, a böngészőfülön „Címertan” áll, a stíluslap csatolva van. |
| 2. | A teljes tartalom `main` elemben van. A „Címertan” egyes szintű címsor, a három rész címe kettes szintű, és mindhárom rész külön `section`. |
| 3. | Az első mondat végén a csillag felső indexben legyen, és egyben link: kattintásra az oldal alján lévő jegyzetre ugrik, amelynek azonosítója `note`. |
| 4. | A címer részei számozott felsorolásban álljanak, előttük a `full-arms.svg` kép, `arms` azonosítóval! A lista számai egyezzenek a képen láthatókkal. |
| 5. | A fémek és a színek pontozott felsorolásban legyenek! A „Fémek:” és a „Színek:” szó `span` elembe kerül, `term` osztállyal. |
| 6. | A szabály („fémre ne kerüljön fém, színre ne kerüljön szín.”) fontos kiemelést (`strong`) kap. |
| 7. | A hét máz egy-egy `figure` elem, benne a képe és a `figcaption`, abban hármas szintű címsorként a neve, alatta bekezdésben a jelölése. Minden képnek legyen helyettesítő szövege! |
| 8. | Mind a hét `figure` a `tincture` osztályt és a saját színének osztályát kapja, például `class="tincture gold"`. A hét kártya közös `div`-ben legyen, `tinctures` osztállyal! |
| 9. | A lap alján lévő jegyzetben a „herold” hangsúlyos (`em`), a „Wikipédia” pedig új lapon nyíló link a megadott címre. |

### CSS

| # | feladat |
|---|---|
| 10. | Az oldal háttere a `background.svg` minta, a szövegszín `#3a2f1d`, a betűtípus Georgia, megfelelő tartalékkal, 18 képpontos. |
| 11. | A `main` háttere 85%-ban fedő fehér, legfeljebb 960 képpont széles, középen áll, 24 képpont belső margóval. |
| 12. | Az egyes szintű címsor középre igazított, nagybetűs, a betűi között 6 képpont hely van. A HTML-ben a szöveg maradjon kisbetűs! |
| 13. | A számozott felsorolás sormagassága 2, a pontozott felsorolás jele négyzet, a `term` osztályú szavak félkövérek. |
| 14. | A címer képe 280 képpont széles, de a szülőjénél sosem szélesebb, és középen áll. |
| 15. | A kártyák fehérek, a szegélyük 1 képpontos, `#c9b98f` színű, de felül 10 képpont vastag. A bennük lévő kép 80 képpont széles, minden középre igazított. |
| 16. | A felső szegély színe kártyánként a szövegfájlban megadott szín, az osztályok segítségével. |
| 17. | Telefonon két kártya fér el egymás mellett. |

### Szélesebb képernyőn

| # | feladat |
|---|---|
| 18. | 768 képponttól a címer képe jobbra lebeg, a „Mázak” címe pedig mindig a kép alatt kezdődik. |
| 19. | 768 képponttól négy kártya fér egy sorba. |

## Minta

Így néz ki a kész oldal 1000 képpont szélesen:

![A kész oldal szélesen: jobbra a számozott címer, alul a hét kártya, soronként négy](images/preview-wide.png)

És így 360 képpont szélesen:

![A kész oldal telefonon: a címer középen, a kártyák kettesével](images/preview-narrow.png)

A sortörések nálad máshová eshetnek. A két mintakép nem része az oldalnak.

A kártyák elhelyezése `inline-block`, `float`, Flexbox vagy Grid is lehet. Az utolsó sor kártyái ezért nálad állhatnak balra zárva is.

## Forrás

Az ötlet a 2018. októberi középszintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_kozep/k_infoism_18okt_fl.pdf). A szöveget, a képeket és a kért formázást átdolgoztuk, a feladatot a mobilos nézettel egészítettük ki.
