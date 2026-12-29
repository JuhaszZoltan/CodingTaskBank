# Modulok, hibák, várakozás

**Haladó feladat: nyolc gyakorlat saját modulra, saját hibaosztályra, aszinkron függvényekre, generátorra és beolvasásra a terminálból.** Ajánlott idő: 90 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Hét rövid feladat a több fájlból álló programhoz, a saját hibákhoz és a várakozáshoz, a végén pedig egy számkitalálós játék, amely a terminálból kérdez.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- A főprogram: `modules-errors-async.js`, mellette a `money.js` és a `guess.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node modules-errors-async.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.
- Mentsd mellé a [`package.json`](package.json) fájlt is: ebből tudja a Node.js, hogy a programod modulokat használ.
- Az aszinkron műveleteket `async` és `await` kulcsszóval kezeld, `then` ne legyen a programban.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- A főprogram: `modules-errors-async.ts`, mellette a `money.ts` és a `guess.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node modules-errors-async.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript @types/node
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Mentsd mellé a [`package.json`](package.json) fájlt is: ebből tudja a Node.js, hogy a programod modulokat használ.
- Az aszinkron műveleteket `async` és `await` kulcsszóval kezeld, `then` ne legyen a programban. A függvények visszatérési típusa is szerepeljen, például `Promise<string>`.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Saját modul

*Amit gyakorolsz: `export`, `import`.*

A `money.js` (TypeScriptben: `money.ts`) fájlból két függvényt exportálj! A `parseAmount(text)` szövegből egész számot készít, a benne lévő szóközöket figyelmen kívül hagyja. A `formatAmount(amount)` magyar ezres tagolással és a `Ft` végződéssel adja vissza az összeget. Importáld őket a főprogramba a fájl nevével és kiterjesztésével együtt, és próbáld ki a `"12 500"` szöveggel!

```plaintext
1. feladat
12 500 Ft
```

### 2. Saját hiba

*Amit gyakorolsz: `extends Error`, `instanceof`.*

Írj a modulba `InvalidAmountError` osztályt, amely az `Error` leszármazottja, és az `input` tulajdonságában megőrzi a hibás szöveget! A `parseAmount` ezt dobja, ha a szöveg üres, nem egész szám, vagy negatív. Próbáld ki a `"sok"` szöveggel, és írd ki a hiba nevét, üzenetét és a hibás szöveget!

```plaintext
2. feladat
InvalidAmountError | Nem érvényes összeg: "sok" | sok
```

### 3. Hibás sorok kihagyása

*Amit gyakorolsz: `try` a ciklusban, a váratlan hiba továbbdobása.*

Add össze az érvényes összegeket ebből a tömbből: `"1200", "ezer", "4 300", "", "-50", "800"`! A hibásakat gyűjtsd ki külön! A `catch` csak a saját hibádat kezelje, minden mást dobjon tovább.

```plaintext
3. feladat
Összeg: 6300 Ft
Hibás: "ezer", "", "-50"
```

A négyjegyű számot a magyar tagolás egyben hagyja, ezért nincs szóköz a 6300-ban.

### 4. Forr a víz

*Amit gyakorolsz: `Promise`, `async`, `await`.*

Írj `wait(ms)` függvényt, amely ennyi ezredmásodperc múlva teljesülő `Promise`-t ad vissza! Írj `boil()` nevű `async` függvényt: kiírja, hogy felteszed a vizet, vár 300 ezredmásodpercet, és a `Forr a víz.` szöveget adja vissza! Indítsd el, és amíg a víz melegszik, írd ki a főprogramból, hogy előveszed a bögrét! Csak ezután várd meg az eredményt!

```plaintext
4. feladat
Felteszem a vizet.
Előveszem a bögrét.
Forr a víz.
```

### 5. Egymás után vagy egyszerre?

*Amit gyakorolsz: `Promise.all`, időmérés.*

Írj `download(name, ms)` függvényt, amely letöltést játszik el: vár `ms` ezredmásodpercet, majd a `<név> kész` szöveget adja vissza! Tölts le három, egyenként 300 ezredmásodperces fájlt előbb egymás után, majd egyszerre! Írd ki mindkét esetben, hány másodpercig tartott, egy tizedesjegyre!

```plaintext
5. feladat
Egymás után: 0.9 mp
Egyszerre: 0.3 mp
```

### 6. Ha az egyik nem sikerül

*Amit gyakorolsz: `Promise.allSettled`.*

Ha a fájl neve `.tmp` végű, a `download` dobjon hibát! Indítsd el egyszerre az `a.jpg` (200), a `b.tmp` (100) és a `c.jpg` (50) letöltését! Mindegyikről írd ki, sikerült-e, az indítás sorrendjében!

```plaintext
6. feladat
a.jpg kész
Hiba: b.tmp nem tölthető le
c.jpg kész
```

### 7. Végtelen sorozat

*Amit gyakorolsz: generátor (`function*`, `yield`).*

A Fibonacci-sorozat két egyessel kezdődik, és minden további tagja az előző kettő összege. Írj generátort, amely **végtelen** sorozatként adja a tagokat, és írd ki vele a 100-nál nem nagyobbakat!

```plaintext
7. feladat
1 1 2 3 5 8 13 21 34 55 89
```

### 8. Találd ki!

*Amit gyakorolsz: beolvasás a terminálból (`node:readline/promises`).*

Ez külön program legyen: `guess.js` (TypeScriptben: `guess.ts`). Gondoljon a gép egy véletlen számra 1 és 100 között! Kérjen tippeket, amíg el nem találod, és minden tipp után mondja meg, nagyobbra vagy kisebbre gondolt-e! Ha a beírt érték nem egész szám, vagy nem 1 és 100 közé esik, figyelmeztessen, és ez ne számítson tippnek! A végén írja ki, hány tippből sikerült, és a program lépjen is ki!

```plaintext
Tipped (1–100): «50»
Nagyobbra gondoltam.
Tipped (1–100): «abc»
1 és 100 közötti egész számot írj!
Tipped (1–100): «75»
Kisebbre gondoltam.
Tipped (1–100): «62»
Eltaláltad, 3 tippből!
```

A `«…»` közötti részt a felhasználó gépelte be. A gondolt szám minden futáskor más.
