# Tömbök munkában

**Középhaladó feladat: nyolc rövid gyakorlat tömbökre, a saját ciklustól a szűrésen és a rendezésen át a tömbök tömbjéig.** Ajánlott idő: 60 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Nyolc rövid feladat a tömbökhöz: az elsőt még saját ciklussal oldod meg, a többihez a nyelv kész tömbmetódusait használod.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `arrays.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node arrays.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `arrays.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node arrays.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- A tömbök típusát is írd ki (`number[]`, `string[]`, `boolean[][]`). Ahol a metódus nem biztos, hogy talál elemet, az eredmény típusa ezt is mutassa.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Egy hét hőmérséklete

*Amit gyakorolsz: `for…of`, összegzés, minimum, maximum.*

Egy hét reggeli hőmérsékletei: `-2, 3, 5, 1, -4, 0, 7`. Írd ki az átlagot egy tizedesjegyre, a legkisebb és a legnagyobb értéket! Mindhármat **egyetlen saját ciklussal** számítsd ki!

```plaintext
1. feladat
Átlag: 1.4, minimum: -4, maximum: 7
```

### 2. Sor a jegypénztárnál

*Amit gyakorolsz: `push`, `pop`, `shift`, `unshift`, `join`.*

A sorban Bea és Csaba áll. Dóra beáll a végére, Anna az elejére. A pénztáros kiszolgálja az elsőt, az utolsó pedig megunja a várakozást, és elmegy. Írd ki, kit szolgáltak ki, és kik maradtak a sorban!

```plaintext
2. feladat
Kiszolgálva: Anna
A sorban: Bea, Csaba (2 fő)
```

### 3. Fagyos reggelek

*Amit gyakorolsz: `filter`, `map`.*

Az 1. feladat tömbjéből készíts két újat: az egyikben csak a fagypont alatti értékek legyenek, a másikban minden érték Fahrenheitben, egészre kerekítve (`F = C · 1,8 + 32`)! Írd ki mindkét tömböt!

```plaintext
3. feladat
[ -2, -4 ]
[
  28, 37, 41, 34,
  25, 32, 45
]
```

### 4. Kérdések a hétről

*Amit gyakorolsz: `some`, `every`, `find`, `findIndex`.*

Válaszolj ugyanabból a tömbből, soronként egy értékkel:

- Volt-e 6 foknál melegebb reggel?
- Minden reggel -5 foknál melegebb volt?
- Melyik az első 3 foknál magasabb érték?
- Hányadik indexen áll a 0?

```plaintext
4. feladat
true
true
5
5
```

### 5. Rendezési csapda

*Amit gyakorolsz: `toSorted`, összehasonlító függvény, magyar ábécé.*

Rendezd a `40, 100, 7, 25` tömböt előbb paraméter nélküli `toSorted()` hívással! Az eredmény meglepő lesz, mert a metódus szövegként hasonlít össze. Utána rendezd a számokat helyesen, növekvő sorrendbe! Végül tedd magyar ábécérendbe (`localeCompare`) ezeket a szavakat: `zebra, őz, alma, Ödön, oroszlán`!

```plaintext
5. feladat
[ 100, 25, 40, 7 ]
[ 7, 25, 40, 100 ]
[ 'alma', 'oroszlán', 'Ödön', 'őz', 'zebra' ]
```

### 6. A leghosszabb szó

*Amit gyakorolsz: `reduce`.*

A szavak: `hegy, vízesés, tó, barlang, ösvény`. Melyik a leghosszabb, és hány betűből áll az öt szó összesen? Holtversenynél az első számít. Mindkettőt `reduce` hívással oldd meg!

```plaintext
6. feladat
vízesés 26
```

### 7. Ismétlődő számok

*Amit gyakorolsz: `Set`, kiterjesztés (`...`), `indexOf`.*

A számok: `5, 12, 5, 33, 12, 5, 80`. Készíts olyan tömböt, amelyben mindegyik csak egyszer szerepel, és olyat is, amelyben azok vannak egyszer, amelyek az eredetiben ismétlődtek!

```plaintext
7. feladat
[ 5, 12, 33, 80 ]
[ 5, 12 ]
```

### 8. Szabad helyek a moziban

*Amit gyakorolsz: tömbök tömbje, a tömbmetódusok indexe.*

Egy kis moziterem foglaltsága, soronként négy hellyel; a `true` a foglalt hely:

```plaintext
true,  true,  false, true
false, false, false, true
true,  true,  true,  true
```

Rajzold ki a termet! A foglalt hely `■`, a szabad `□`. A sor végére írd ki a szabad helyek számát!

```plaintext
8. feladat
1. sor: ■ ■ □ ■  szabad: 1
2. sor: □ □ □ ■  szabad: 3
3. sor: ■ ■ ■ ■  szabad: 0
```
