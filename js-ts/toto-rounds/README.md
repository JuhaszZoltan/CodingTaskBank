# Totófordulók

**Vizsgaszintű feladat: valódi adatfájl beolvasása objektumokba, statisztika, a leghosszabb sorozat keresése és JSON-fájl írása.** Ajánlott idő: 90 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

A totóban 13 + 1 labdarúgó-mérkőzés kimenetelét kell eltalálni. Az `1` a hazai, a `2` a vendégcsapat győzelmét, az `X` a döntetlent jelenti. Egy fájlban több mint húsz év fordulóinak adatait kapod meg: írj programot, amely ezekből válaszol a kérdésekre!

## A forrásfájl

A [`toto.txt`](toto.txt) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, utána minden sor egy forduló, **a legújabbtól a legrégebbiig**. Az első pár sor:

```plaintext
Év;Hét;Forduló;T13p1;Ny13p1;Eredmények
2020;18;1;0;0;2X22211X1X11X1
2020;17;1;0;0;2221XX12222121
2020;16;2;0;0;1111XX11X12X1X
```

| oszlop | jelentése |
|---|---|
| `Év` | a forduló éve |
| `Hét` | az éven belül hányadik hét |
| `Forduló` | a héten belül hányadik forduló |
| `T13p1` | a 13 + 1 találatos (telitalálatos) szelvények száma, lehet 0 |
| `Ny13p1` | egy telitalálatos szelvény nyereménye forintban |
| `Eredmények` | a 14 mérkőzés kimenetele, elválasztó nélkül |

A Windows a sorok végét két karakterrel jelöli (`\r\n`), és a fájl is ilyen: a daraboláskor erre figyelj!

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `toto-rounds.js`, a `toto.txt` mellé mentve. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node toto-rounds.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.
- Mentsd mellé a [`package.json`](package.json) fájlt is: ebből tudja a Node.js, hogy a programod modulokat használ.
- A fordulókból objektumok legyenek, angol nevű tulajdonságokkal. A fájlt a `node:fs` modullal olvasd és írd.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `toto-rounds.ts`, a `toto.txt` mellé mentve. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node toto-rounds.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript @types/node
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Mentsd mellé a [`package.json`](package.json) fájlt is: ebből tudja a Node.js, hogy a programod modulokat használ.
- A fordulót `interface` írja le, angol nevű tulajdonságokkal. Egy mérkőzés kimenetelének típusa ne `string` legyen, hanem olyan saját típus, amely csak a három lehetséges jelet engedi meg. A fájlt a `node:fs` modullal olvasd és írd.

## Feladatok

A program a fájlt a nevével, útvonal nélkül nyissa meg, és egy objektumokból álló tömbbe olvassa be, a számokat számként. A tömbben a fordulók **időrendben** álljanak, a legrégebbi legyen az első. Minden feladat előtt írd ki a sorszámát!

| # | feladat |
|---|---|
| 1. | Hány forduló adatait tartalmazza a fájl? Melyik év hányadik hetén volt az első és az utolsó? |
| 2. | Hány fordulóban volt telitalálatos szelvény? Mennyi volt a legnagyobb nyeremény, és mikor fizették ki? |
| 3. | Az összes mérkőzésből hány végződött hazai győzelemmel, hány döntetlennel és hány vendéggyőzelemmel? Írd ki a százalékot is, egy tizedesjegyre, egymás alá igazítva! |
| 4. | Melyik három évben volt a legtöbb telitalálatos forduló? Azonos darabszámnál a korábbi év álljon előrébb! |
| 5. | Hány egymást követő fordulóban nem volt telitalálat a leghosszabb ilyen időszakban? Mettől meddig tartott? Holtversenynél az első számít. |
| 6. | Hány olyan forduló volt, amelyben egyetlen döntetlen sem volt, és hány olyan, amelyben egyetlen vendéggyőzelem sem? A két kérdésre ugyanaz a függvény válaszoljon! |
| 7. | Írd a `hits-2019.json` fájlba a 2019-es telitalálatos fordulókat, időrendben! Mindegyikről a hét, a forduló, a telitalálatok száma és az összesen kifizetett összeg (a telitalálatok száma szorozva a nyereménnyel) szerepeljen `week`, `round`, `winners` és `total` néven! A képernyőre írd ki, hány forduló került a fájlba! |

## Minta a kimenethez

```plaintext
1. feladat
Fordulók száma: 1630
Az első: 1998. 1. hét, az utolsó: 2020. 18. hét
2. feladat
Telitalálatos fordulók: 662
A legnagyobb nyeremény: 57 145 865 Ft (2013. 8. hét)
3. feladat
hazai győzelem  10345  45.3%
döntetlen        5759  25.2%
vendéggyőzelem   6716  29.4%
4. feladat
2019: 41 forduló
2013: 37 forduló
2016: 37 forduló
5. feladat
A leghosszabb várakozás: 10 forduló
2013. 26. hét – 2013. 30. hét
6. feladat
Döntetlen nélkül: 33, vendéggyőzelem nélkül: 10
7. feladat
hits-2019.json: 41 forduló
```

A `hits-2019.json` eleje:

```json
[
  {
    "week": 2,
    "round": 2,
    "winners": 106,
    "total": 17396720
  },
  {
    "week": 4,
    "round": 2,
    "winners": 26,
    "total": 10481770
  },
  …
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

> A 2020. októberi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a kérdések nagy részét kicseréltük. Az adatok (`toto.txt`) az eredeti forráscsomagból valók.
