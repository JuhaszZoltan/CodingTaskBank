# Számok és szövegek

**Kezdő feladat: nyolc rövid gyakorlat sablonszövegre, kerekítésre, maradékra, átalakításra és szövegek feldolgozására.** Ajánlott idő: 45 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Nyolc rövid feladat, amelyekkel a szövegek és a számok kezelését gyakorolhatod. Egymástól függetlenek, bármelyikkel kezdheted.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `strings-and-numbers.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node strings-and-numbers.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `strings-and-numbers.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node strings-and-numbers.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Ebben a feladatsorban minden változó típusát írd is ki (`const name: string = …`), hogy megszokd a jelölést.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Hány éves?

*Amit gyakorolsz: sablonszöveg (`${…}`).*

Tárold a nevet (`Kerek Ilka`), a születési évet (2009) és az aktuális évet (2027)! Írd ki egyetlen sablonszöveggel, hány éves lesz az illető az aktuális év végén!

```plaintext
1. feladat
Kerek Ilka életkora 2027 végén: 18 év
```

### 2. Celsius és Fahrenheit

*Amit gyakorolsz: számolás, kerekítés kiíráskor.*

Számítsd át a 21,5 °C-ot Fahrenheitre! A képlet: `F = C · 1,8 + 32`. Az eredményt egy tizedesjegyre írd ki!

```plaintext
2. feladat
21.5 °C = 70.7 °F
```

### 3. Percből óra

*Amit gyakorolsz: egészrész, maradék.*

Hány óra és hány perc az 500 perc?

```plaintext
3. feladat
500 perc = 8 óra 20 perc
```

### 4. Szöveg vagy szám?

*Amit gyakorolsz: `typeof`, átalakítás számmá.*

Az `input` változóban a `"12"` **szöveg** van. Adj hozzá 5-öt úgy, ahogy van, majd úgy is, hogy előbb számmá alakítod! Mindkét eredmény mellé írd ki a típusát is!

```plaintext
4. feladat
125 string
17 number
```

### 5. Kerekítés öt forintra

*Amit gyakorolsz: `Math.round`, ezres tagolás.*

Egy termék 4158 forintba kerül, és hármat veszel belőle. Készpénzes fizetéskor a végösszeget a legközelebbi 5-re végződő vagy kerek tízes összegre kell kerekíteni. Írd ki a fizetendő összeget magyar ezres tagolással (`toLocaleString("hu-HU")`)!

```plaintext
5. feladat
Fizetendő: 12 475 Ft
```

### 6. Rendbe tett név

*Amit gyakorolsz: `trim`, `split`, kis- és nagybetű, egy szöveg része.*

Valaki így gépelte be a nevét: `"  kerek ilka "`. Vedd le a széléről a szóközöket, tedd nagybetűssé a két név első betűjét, és írd ki a monogramot is!

```plaintext
6. feladat
Kerek Ilka, monogram: K. I.
```

### 7. Elrejtett jelszó

*Amit gyakorolsz: `length`, `repeat`, `at`.*

Írd ki a `kiskutya` jelszót úgy, hogy csak az első és az utolsó betűje látsszon! Annyi csillag legyen a kettő között, ahány betűt elrejtesz.

```plaintext
7. feladat
k******a
```

### 8. Fájlnév darabokban

*Amit gyakorolsz: `lastIndexOf`, `slice`.*

Bontsd a `nyaralas.2027.jpg` fájlnevet névre és kiterjesztésre! A névben is lehet pont: a kiterjesztés az **utolsó** pont után kezdődik. A kiterjesztést nagybetűvel írd ki!

```plaintext
8. feladat
Név: nyaralas.2027
Kiterjesztés: JPG
```
