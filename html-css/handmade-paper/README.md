# Merített papír

**Alapvizsga-szintű feladat: weboldal drótváz alapján, saját stíluslappal, telefonra és széles képernyőre.** Ajánlott idő: 60 perc.

Egy kézműves műhely papírmerítést tanít, és egy rövid útmutatót szeretne a honlapjára. A grafikus csak drótvázat küldött: az elrendezést erről kell leolvasnod, a színeket és a méreteket a leírásból.

## Kapott fájlok

| fájl | mire való |
|---|---|
| [`texts.txt`](texts.txt) | az oldal minden szövege, `UTF-8` kódolással; az első sor a fejlécben álló név |
| [`sheets.svg`](images/sheets.svg), [`frame.svg`](images/frame.svg) | a kész papírlapok és a szita képe |
| [`background.svg`](images/background.svg) | az oldal háttérmintája |

## A drótváz

![Drótváz: balra a széles, jobbra a telefonos elrendezés. Szélesen a fejlécben a név balra, a menü jobbra van; a kép és a főcím, majd a felsorolás és a kép két hasábban; a hat lépés két sorban, hármasával; alattuk a figyelmeztetés és a lábléc. Telefonon minden egymás alatt van.](images/wireframe.svg)

## Követelmények

- A főmappában `index.html`, a `css` mappában `style.css`, az `images` mappában a képek legyenek.
- Keretrendszert ne használj, és formázás csak a stíluslapban legyen.
- Az alap a telefonos nézet legyen, a szélest egyetlen médialekérdezés adja hozzá!
- A kész HTML-ben az [ellenőrző](https://validator.w3.org/#validate_by_upload) ne találjon hibát.

## Feladatok

### HTML

| # | feladat |
|---|---|
| 1. | Az oldal nyelve magyar, kódolása UTF-8, a `viewport` be van állítva, a böngészőfülön „Merített papír” áll, a stíluslap csatolva van. |
| 2. | Az oldal `header`, `main` és `footer` részből áll. A fejlécben a név `logo` azonosítójú bekezdés, a menü `nav` elemben lévő felsorolás két linkkel, a második és a harmadik szakaszra. |
| 3. | A `main` három szakasza: `intro`, `tools` és `steps` azonosítóval. A főcím egyes, a szakaszcímek kettes, a lépések neve hármas szintű címsor. |
| 4. | A hozzávalók pontozott felsorolásban vannak. A bevonatos papírról szóló mondat alattuk, hangsúlyos (`em`) kiemeléssel. A szita képe `figure`, aláírással. |
| 5. | A hat lépés **egyetlen** számozott felsorolás: a számokat a böngésző írja ki, ne te. Minden elemében egy címsor és egy bekezdés van. |
| 6. | A lefolyóról szóló figyelmeztetés `warning` osztályú `div`. Az első mondata fontos kiemelést (`strong`) kap. |
| 7. | A lábléc két bekezdés, a szerzői jogi jellel. Az e-mail-címre kattintva a levelező nyíljon meg! |
| 8. | Minden képnek legyen értelmes helyettesítő szövege! |

### CSS, minden méretben

| # | feladat |
|---|---|
| 9. | Univerzális szelektorral nullázz minden külső és belső margót, és állítsd a méretezést `border-box` értékre! |
| 10. | Az oldal háttere a `background.svg` minta, a szövegszín `#2f3b35`, a betűtípus Tahoma, megfelelő tartalékkal, a sormagasság 1,6. |
| 11. | A fejléc és a lábléc háttere `#3d5a4c`, a szövegük és a linkjeik fehérek, a belső margójuk 16 képpont. A `logo` másfélszeres méretű és félkövér. |
| 12. | A menüben nincs felsorolásjel, a két link egymás mellett áll, aláhúzás csak akkor van, ha az egér a linken van. |
| 13. | A `main` az ablak 92%-a, de legfeljebb 1100 képpont, és középen áll. A szakaszok között legyen jól látható térköz! |
| 14. | A képek kitöltik a helyüket, a sarkuk 8 képpont sugarú. A címsorok színe `#3d5a4c`. |
| 15. | A lépések fehér kártyák: 16 képpont belső margó, 1 képpontos `#c8bfa9` szegély, 8 képpont sugarú lekerekítés és halvány árnyék. A sorszám a kártyán **belül** legyen! |
| 16. | A figyelmeztetés háttere `#fdeccd`, bal oldalán 6 képpontos, `#d9822b` színű szegély van. |

### 768 képponttól

| # | feladat |
|---|---|
| 17. | A fejlécben a név balra, a menü jobbra kerül, egy sorban. |
| 18. | Az `intro` és a `tools` tartalma két egyforma széles hasáb, köztük térközzel. A „Mi kell hozzá?” cím a két hasáb fölött marad. |
| 19. | A hat lépés két sorban, hármasával áll, egyforma szélesen. |

## Ellenőrizd

| ablakszélesség | mit kell látnod |
|---|---|
| 360 képpont | minden egymás alatt, vízszintes görgetősáv nélkül |
| 767 képpont | még mindig a telefonos elrendezés, a név és a menü is középen, egymás alatt |
| 768 képpont | két hasáb, soronként három lépés |
| 1400 képpont | a tartalom 1100 képpont széles, a fejléc háttere az ablak széléig ér |

## Forrás

Az ötlet a 2017. októberi középszintű informatika ismeretek érettségi 4. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2017osz_kozep/k_infoism_17okt_fl.pdf). A témát, a szöveget és a képeket lecseréltük, a feladatot drótvázzal és mobilos nézettel egészítettük ki.
