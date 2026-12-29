# Könyvek és más objektumok

**Középhaladó feladat: nyolc rövid gyakorlat objektumokra, másolásra, hiányzó adatokra, csoportosításra és JSON-ra.** Ajánlott idő: 60 perc.

> JavaScriptben és TypeScriptben is megoldhatod. Ami nyelvenként eltér, külön szerepel.

Nyolc rövid feladat az objektumokhoz, nagyobb részük egy kis könyvespolc adataival. Az 1–4. feladatot sorban oldd meg, a 7. és a 8. pedig a 4. feladat könyveit használja. Az 5. és a 6. önálló.

## Követelmények

### JavaScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**.
- Egyetlen programfájl: `objects.js`. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node objects.js
  ```

- A változókat `const` és `let` szóval vezesd be, `var` ne legyen a programban. Az egyenlőséget `===` jellel vizsgáld.

### TypeScriptben

- **Node.js 22.18** vagy újabb. Az ajánlott szerkesztő a **Visual Studio Code**: a típushibát már gépelés közben aláhúzza.
- Egyetlen programfájl: `objects.ts`. Mentsd mellé a [`tsconfig.json`](tsconfig.json) fájlt. Futtasd a VS Code beépített termináljából (**Terminal > New Terminal**):

  ```bash
  node objects.ts
  ```

- A Node.js a típusokat csak kihagyja, nem ellenőrzi. Az ellenőrzéshez telepítsd egyszer a fordítót a program mappájába, utána a második paranccsal bármikor ellenőrizhetsz. Ha nem ír ki semmit, nincs típushiba.

  ```bash
  npm install --save-dev typescript
  npx tsc --noEmit
  ```

  Ha a PowerShell szerint a szkriptek futtatása le van tiltva (*running scripts is disabled on this system*), engedélyezd egyszer a saját felhasználódnak: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.

- A változóknak, a paramétereknek és a visszatérési értékeknek legyen típusa, `any` ne legyen a programban. `var` helyett `const` és `let`, az egyenlőséghez `===` kell.
- A könyvet `Book` nevű `interface` írja le, az elhagyható adatokat `?` jelölje benne. A kulcs–érték objektumok típusa `Record<string, …>` legyen.

## Feladatok

Minden feladat előtt írd ki a sorszámát, ahogy a mintákban látod. A megadott adatokat tárold változóban, és a program más adatokkal is helyes választ adjon. Ha egy változónév már foglalt, tedd a feladatot `{ }` közé: a `const` és a `let` csak a saját blokkjában él.

### 1. Egy könyv

*Amit gyakorolsz: objektum létrehozása, tulajdonság módosítása.*

Hozz létre egy könyvet ezekkel az adatokkal: `title`: *A köd kapitánya*, `author`: *Szirtes Nóra*, `pages`: 312, `isRead`: hamis! Utána jelöld olvasottnak, adj neki `rating` néven 4-es értékelést, és írd ki az objektumot!

```plaintext
1. feladat
{
  title: 'A köd kapitánya',
  author: 'Szirtes Nóra',
  pages: 312,
  isRead: true,
  rating: 4
}
```

### 2. Szétbontás

*Amit gyakorolsz: destrukturálás, átnevezés.*

Vedd ki **egyetlen utasítással** a könyvből a címet, a szerzőt és az oldalszámot! Az oldalszám `length` nevű változóba kerüljön.

```plaintext
2. feladat
Szirtes Nóra: A köd kapitánya (312 oldal)
```

### 3. Másolat vagy ugyanaz?

*Amit gyakorolsz: hivatkozás, másolás kiterjesztéssel (`...`).*

Tedd a könyvet a `sameBook` változóba is, sima értékadással! Készíts belőle `copy` néven másolatot is, más címmel és olvasatlanul! Utána a `sameBook` oldalszámát írd át 320-ra! Írd ki mindhárom oldalszámot, majd azt, hogy a könyv azonos-e a `sameBook`, illetve a `copy` objektummal! Magyarázd meg magadnak az eredményt!

```plaintext
3. feladat
320 320 312
true false
```

### 4. Ami hiányozhat

*Amit gyakorolsz: `?.`, `??`.*

Tedd tömbbe az első könyvet és ezt a hármat:

| cím | szerző | oldal | olvasott | sorozat | értékelés |
|---|---|---|---|---|---|
| Pókfonal | Bíbor Ákos | 188 | igen | Padlás, 1. rész | |
| Huzat | Bíbor Ákos | 204 | nem | Padlás, 2. rész | |
| Tizenhárom teáskanna | Rév Olga | 96 | igen | | 0 |

A `series` saját objektum legyen `name` és `part` tulajdonsággal. Ami a táblázatban üres, az az objektumból is hiányozzon. Írd ki mindegyik könyv címét, a sorozatát és az értékelését! Vigyázz: a 0 is értékelés.

```plaintext
4. feladat
A köd kapitánya | önálló kötet | 4
Pókfonal | Padlás | nincs értékelés
Huzat | Padlás | nincs értékelés
Tizenhárom teáskanna | önálló kötet | 0
```

### 5. Itallap

*Amit gyakorolsz: `Object.entries`, `Object.values`, `padEnd`, `padStart`.*

Az árak egyetlen objektumban vannak: kakaó 690, limonádé 850, tea 520 forint. Írd ki az itallapot pontokkal kitöltve, majd azt, mennyibe kerül mindháromból egy! A név 10, az ár 5 karakter széles.

```plaintext
5. feladat
kakaó.......690 Ft
limonádé....850 Ft
tea.........520 Ft
Összesen: 2060 Ft
```

### 6. Szószámláló

*Amit gyakorolsz: tulajdonság elérése változóból (`counts[word]`).*

Számold meg, melyik szó hányszor szerepel ebben a szövegben: `sárga bögre görbe bögre sárga sárga gomb`! Az eredmény egy objektum: a kulcs a szó, az érték a darabszám.

```plaintext
6. feladat
{ 'sárga': 3, 'bögre': 2, 'görbe': 1, gomb: 1 }
```

### 7. Szerzőnként

*Amit gyakorolsz: csoportosítás, tömb egy objektumban.*

Készíts a 4. feladat könyveiből olyan objektumot, amelyben a szerző neve a kulcs, az érték pedig a könyvei címének tömbje!

```plaintext
7. feladat
{
  'Szirtes Nóra': [ 'A köd kapitánya' ],
  'Bíbor Ákos': [ 'Pókfonal', 'Huzat' ],
  'Rév Olga': [ 'Tizenhárom teáskanna' ]
}
```

### 8. Szövegként elküldve

*Amit gyakorolsz: `JSON.stringify`, `JSON.parse`.*

Alakítsd a *Pókfonal* objektumát JSON-szöveggé, és írd ki! Utána alakítsd vissza, írd ki belőle, hányadik rész a sorozatban, majd azt is, hogy a visszaalakított objektum azonos-e az eredetivel!

```plaintext
8. feladat
{"title":"Pókfonal","author":"Bíbor Ákos","pages":188,"isRead":true,"series":{"name":"Padlás","part":1}}
1 false
```
