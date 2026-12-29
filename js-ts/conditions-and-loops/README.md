# Elágazások és ciklusok

**Kezdő feladat: nyolc rövid gyakorlat elágazásra, összetett feltételre, számlálós és feltételes ciklusra.** Ajánlott idő: 60 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Nyolc rövid feladat az elágazások és a ciklusok gyakorlására, a köszönéstől a megrakott utánfutóig. Egymástól függetlenek, bármelyikkel kezdheted.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `conditions-and-loops.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node conditions-and-loops.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `conditions-and-loops.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node conditions-and-loops.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Ebben a feladatsorban minden változó típusát írd is ki (`let steps: number = 0`), hogy megszokd a jelölést.
- A 2. feladatban a szín típusa ne `string` legyen, hanem egy saját típus, amely csak a három megadott szót engedi meg.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Napszakok

*Amit gyakorolsz: `if`, `else if`, `else`, `for…of`.*

Melyik köszönés illik a 4, a 8, a 17 és a 20 órához? 6 óra előtt és 22 órától `Jó éjszakát!`, 10 óra előtt `Jó reggelt!`, 18 óra előtt `Jó napot!`, egyébként `Jó estét!`. Az órákat tedd tömbbe, és járd be!

```plaintext
1. feladat
4 óra: Jó éjszakát!
8 óra: Jó reggelt!
17 óra: Jó napot!
20 óra: Jó estét!
```

### 2. Jelzőlámpa

*Amit gyakorolsz: `switch`, `break`.*

Írd ki a `piros`, a `zöld` és a `sárga` lámpához, mit kell tenni! A döntést `switch` hozza meg.

```plaintext
2. feladat
piros: Állj!
zöld: Indulhatsz!
sárga: Várj!
```

### 3. Szökőévek

*Amit gyakorolsz: `&&`, `||`, feltételes kifejezés (`? :`).*

Szökőév az az év, amely osztható 4-gyel, de 100-zal nem; a 400-zal osztható év viszont mindig szökőév. Döntsd el az 1900, a 2000, a 2024 és a 2027 évről, hogy szökőév-e!

```plaintext
3. feladat
1900: nem szökőév
2000: szökőév
2024: szökőév
2027: nem szökőév
```

### 4. Visszaszámlálás

*Amit gyakorolsz: csökkenő `for` ciklus, szöveg összerakása.*

Számolj vissza 10-től 1-ig, egyetlen sorban!

```plaintext
4. feladat
10 9 8 7 6 5 4 3 2 1 Rajt!
```

### 5. Szorzótábla

*Amit gyakorolsz: egymásba ágyazott ciklus, igazítás `padStart` segítségével.*

Írd ki az 5 × 5-ös szorzótáblát! Minden szám négy karakter szélesen, jobbra igazítva álljon.

```plaintext
5. feladat
   1   2   3   4   5
   2   4   6   8  10
   3   6   9  12  15
   4   8  12  16  20
   5  10  15  20  25
```

### 6. A 3n + 1 játék

*Amit gyakorolsz: `while` ciklus.*

Indulj el a 12-ről! Ha a szám páros, felezd meg; ha páratlan, szorozd meg hárommal, és adj hozzá egyet! Addig ismételd, amíg 1-hez nem érsz! Írd ki az utat és a lépések számát!

```plaintext
6. feladat
12 → 6 → 3 → 10 → 5 → 16 → 8 → 4 → 2 → 1
Lépések: 9
```

### 7. Számjegyek összege

*Amit gyakorolsz: `while`, maradékos osztás.*

Mennyi a 90417 számjegyeinek összege? A számot ne alakítsd szöveggé: a `% 10` adja az utolsó számjegyet.

```plaintext
7. feladat
Számjegyek összege: 21
```

### 8. Tele az utánfutó

*Amit gyakorolsz: `continue`, `break`.*

Egy utánfutóra legfeljebb 300 kg kerülhet. A dobozok tömege sorban: `80, 120, -5, 60, 90, 40`. Rakd fel őket ebben a sorrendben! A nem pozitív adat hibás, azt hagyd ki. Amint a soron következő doboz már nem fér fel, állj meg, a többit meg se nézd! A végén írd ki, hány dobozt raktál fel, és mennyi a tömegük összesen!

```plaintext
8. feladat
-5 kg: hibás adat, kimarad
90 kg: már nem fér fel
Felrakva: 3 doboz, 260 kg
```
