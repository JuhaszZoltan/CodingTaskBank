# Kis függvények

**Kezdő feladat: kilenc kis függvény paraméterrel, alapértékkel, visszahívással és rekurzióval.** Ajánlott idő: 60 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Kilenc kis függvény: mindegyikkel egy újabb nyelvi elemet gyakorolhatsz, az első `return`-től a függvényt visszaadó függvényig.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `functions.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node functions.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `functions.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node functions.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Ha egy függvény `null` értéket is visszaadhat, a visszatérési típusa ezt is mutassa.
- A függvényt váró paraméternek is legyen pontos típusa, például `(index: number) => void`.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él. A függvények ne írjanak a képernyőre, hanem adják vissza az eredményt; a kiírás a függvényen kívül legyen.

### 1. Páros?

*Amit gyakorolsz: `function`, `return`, logikai érték.*

Írj `isEven(n)` (TypeScriptben: `isEven(n: number): boolean`) függvényt, amely megadja, hogy a szám páros-e! Próbáld ki a 8, a 7 és a 0 értékkel!

```plaintext
1. feladat
true false true
```

### 2. Korlátok között

*Amit gyakorolsz: nyílfüggvény, több paraméter.*

Írj `clamp(value, min, max)` **nyílfüggvényt**! Ha az érték a két határ közé esik, saját magát adja vissza, különben a közelebbi határt. Próbáld ki a 15, a -3 és a 7 értékkel, 0 és 10 között!

```plaintext
2. feladat
10 0 7
```

### 3. Köszönés

*Amit gyakorolsz: paraméter alapértéke.*

Írj `greet(name, greeting)` függvényt, amely egy köszönést ad vissza! A második paraméter elhagyható, az alapértéke `Szia`.

```plaintext
3. feladat
Szia, Ilka!
Jó reggelt, Ilka!
```

### 4. Prímszámok

*Amit gyakorolsz: ciklus és korai `return` egy függvényben.*

Írj `isPrime(n)` függvényt, és írd ki vele az 1 és 30 közötti prímszámokat! Az 1 nem prím.

```plaintext
4. feladat
2 3 5 7 11 13 17 19 23 29
```

### 5. Magánhangzók

*Amit gyakorolsz: `for…of` egy szövegen, `includes`.*

Írj `countVowels(text)` függvényt, amely megszámolja egy szöveg magánhangzóit! Az ékezetes és a nagybetűs magánhangzó is számít. Próbáld ki az `Árvíztűrő tükörfúrógép` és a `brr` szöveggel!

```plaintext
5. feladat
9 0
```

### 6. Átlag, bármennyi számból

*Amit gyakorolsz: maradék paraméter (`...`), `null`.*

Írj `average(...numbers)` függvényt, amely bármennyi számot kaphat, és az átlagukat adja vissza! Ha egyet sem kap, `null` legyen az eredmény.

```plaintext
6. feladat
4 10 null
```

### 7. Ismételd meg!

*Amit gyakorolsz: függvény paraméterként.*

Írj `repeat(times, action)` függvényt, amely a kapott függvényt `times` alkalommal meghívja, és minden híváskor átadja neki, hányadik kör következik! Próbáld ki egy olyan függvénnyel, amely kiírja a kör számát! (Itt a paraméterként átadott függvény írhat a képernyőre.)

```plaintext
7. feladat
1. kör
2. kör
3. kör
```

### 8. Számláló

*Amit gyakorolsz: függvény, amely függvényt ad vissza.*

Írj `createCounter(start)` függvényt! Egy újabb függvényt adjon vissza, amely minden híváskor eggyel nagyobb számot ad. A `start` alapértéke 0. Készíts két számlálót, az egyik 0-ról, a másik 100-ról induljon! Hívd meg az elsőt kétszer, a másodikat egyszer, majd megint az elsőt: nem zavarhatják egymást.

```plaintext
8. feladat
1 2 101 3
```

### 9. Faktoriális

*Amit gyakorolsz: rekurzió.*

Az 5 faktoriálisa `5 · 4 · 3 · 2 · 1`, a 0 faktoriálisa 1. Írj `factorial(n)` függvényt, amely **saját magát hívja**, ciklus nincs benne! Próbáld ki az 5, a 0 és a 10 értékkel!

```plaintext
9. feladat
120 1 3628800
```
