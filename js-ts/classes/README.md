# Osztályok perselytől lejátszási listáig

**Középhaladó feladat: hét gyakorlat privát mezőre, getterre, statikus tagra, öröklésre és hibadobásra.** Ajánlott idő: 75 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Hét feladat, négy kis osztálycsaláddal: persely, hőmérséklet, síkidomok és lejátszási lista. Az 1–3. és az 5–6. feladat egymásra épül.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `classes.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node classes.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.
- Ami nem módosítható kívülről, az privát mezőben (`#`) legyen.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `classes.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node classes.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- Ami nem módosítható kívülről, az privát mezőben (`#`) legyen, ami a konstruktor után nem változik, az `readonly`. A felülírt metódus elé írd ki az `override` szót, a dalt pedig `interface` írja le.
- A Node.js csak azt a TypeScript-elemet tudja kihagyni, amelyből nem kell kódot készíteni. Ezért a mezőket az osztály elején sorold fel, ne a konstruktor paraméterlistájában (`constructor(private x: number)`).

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Persely

*Amit gyakorolsz: konstruktor, privát mező (`#`), getter.*

Írj `PiggyBank` osztályt! A konstruktora a tulajdonos nevét kapja. Az egyenleg 0-ról induljon, és `#balance` néven privát legyen: kívülről a `balance` getter adja meg, módosítani nem lehet. A `deposit(amount)` metódus tesz bele pénzt. Készíts egyet Ilkának, tegyél bele 1500, majd 700 forintot, és írd ki az egyenleget!

```plaintext
1. feladat
2200
```

### 2. Kivét

*Amit gyakorolsz: metódus visszatérési értéke, `toString`.*

A `withdraw(amount)` metódus kivesz a perselyből, és `true` értéket ad vissza. Ha nincs benne elég, az egyenleg ne változzon, és `false` legyen az eredmény. Próbálj kivenni 5000, majd 200 forintot! Írj `toString()` metódust is, és írd ki a perselyt a `String(…)` segítségével!

```plaintext
2. feladat
false true
Ilka perselye: 2000 Ft
```

### 3. Hibás összeg

*Amit gyakorolsz: `throw`, `try`, `catch`.*

Ha a `deposit` nem pozitív számot kap, dobjon `RangeError` hibát a mintában látható szöveggel! Próbáld ki -100 forinttal, kapd el a hibát, és írd ki az üzenetét!

```plaintext
3. feladat
Hiba: Csak pozitív összeget tehetsz be.
```

### 4. Hőmérséklet

*Amit gyakorolsz: `static` mező és metódus.*

Írj `Temperature` osztályt, amely Celsiusban tárolja az értéket! Legyen `freezingPoint` nevű statikus mezője (0), `isFreezing` nevű gettere (igaz, ha az érték legfeljebb ennyi), és `fromFahrenheit(fahrenheit)` nevű statikus metódusa, amely egy kész `Temperature` objektumot ad vissza! A képlet: `C = (F − 32) / 1,8`. Írd ki, hány Celsius-fok a 23 °F, fagy-e ilyenkor, és fagy-e 12 °C-on!

```plaintext
4. feladat
-5 true false
```

### 5. Síkidomok

*Amit gyakorolsz: öröklés, `super`, felülírt metódus.*

Írj `Shape` osztályt egy névvel, egy `getArea()` metódussal, amely 0-t ad vissza, és egy `toString()` metódussal, amely a nevet és a területet adja két tizedesjegyre! Származzon belőle a `Rectangle` (szélesség, magasság) és a `Circle` (sugár), mindkettő a saját `getArea()` metódusával! A `toString()` csak a `Shape` osztályban szerepeljen. Tedd egy tömbbe a 4 × 2,5-ös téglalapot, az 1,5 sugarú kört és a 3 × 3-as téglalapot, és írd ki mindhármat!

```plaintext
5. feladat
téglalap: 10.00 cm²
kör: 7.07 cm²
téglalap: 9.00 cm²
```

### 6. A legnagyobb

*Amit gyakorolsz: közös ős használata, `instanceof`.*

Melyik a legnagyobb területű síkidom a tömbben, és hány kör van benne?

```plaintext
6. feladat
A legnagyobb: téglalap: 10.00 cm²
Körök száma: 1
```

### 7. Lejátszási lista

*Amit gyakorolsz: láncolható metódus (`return this`), privát tömb védelme.*

Írj `Playlist` osztályt! Az `add(title, seconds)` metódus egy dalt vesz fel, és magát a listát adja vissza, így a hívások láncba fűzhetők. A `songs` getter a dalok tömbjének **másolatát** adja, a `duration` getter a teljes időt `perc:másodperc` alakban, a másodperc mindig két számjegyű. Vedd fel egyetlen lánccal az *Esőnap* (201 mp), a *Papírhajó* (164 mp) és a *Kavics* (180 mp) című dalt! Utána hívd meg a `playlist.songs.pop()` metódust, és ellenőrizd, hogy a listában megmaradt mind a három dal!

```plaintext
7. feladat
3 9:05
```
