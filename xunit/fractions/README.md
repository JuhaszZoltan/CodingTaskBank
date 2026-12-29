# Törtek egyszerűsítése

**Alapvizsga-szintű xUnit-feladat: egy saját osztály konstruktorának, metódusának és kivételeinek tesztelése, két elrejtett hiba javításával.** Ajánlott idő: 60 perc.

Egy matematikai gyakorlóprogram törtekkel dolgozik. A diákok panaszkodnak: a program a 4/12-et 2/6-ra egyszerűsíti, pedig az 1/3. Valaki azt is állítja, hogy sikerült nullás nevezőjű törtet készítenie. Írj teszteket a `Fraction` osztályhoz, és javítsd ki, ami rossz!

## A kapott program

A `Fraction.cs` egy pozitív törtet ír le. A szabályok:

| tag | szabály |
|---|---|
| `Fraction(int numerator, int denominator)` | a konstruktor; a számláló és a nevező is legalább 1, különben `ArgumentOutOfRangeException` kivételt dob |
| `Numerator`, `Denominator` | a számláló és a nevező, csak olvasható |
| `Simplify()` | **új** törtet ad vissza, amely már nem egyszerűsíthető tovább; az eredeti tört nem változik meg |
| `ToString()` | a tört szövegként: `3/4`; ha a nevező 1, akkor csak a számláló: `5` |

A szabályok helyesek, a programban viszont **két hiba** van.

## Követelmények

- **.NET 10**, egy solution két projekttel: `Fractions` (*Console App* sablon, **nem** *.NET Framework*) és `Fractions.Tests` (*xUnit Test Project* sablon).
- A [`Fraction.cs`](Fraction.cs) a `Fractions` projektbe kerüljön.
- A tesztprojekt hivatkozzon a programra: jobb klikk a `Fractions.Tests` projekten → *Add → Project Reference…* → `Fractions`.
- A tesztek a `FractionTests` osztályban legyenek. A nevük három részből álljon: *metódus_helyzet_elvárás*.
- A `Program.cs` tartalma mindegy: a programot most csak a tesztek használják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a két projektet, tedd a helyére a kapott fájlt, és állítsd be a hivatkozást! |
| 2. | Írj két `[Fact]` tesztet a `ToString` metódusra: a 3/4 szövege `3/4`, az 5/1 szövege `5`. |
| 3. | Írj egy `[Theory]` tesztet a `Simplify` metódusra! A paraméterei: számláló, nevező és az elvárt szöveg. A sorai: 2/4, 3/4, 6/9, 10/4, 4/12, 12/6, 8/8. Az elvárt szöveget **kézzel** számold ki: a 2/4-é `1/2`, a 12/6-é `2`. |
| 4. | Írj egy `[Fact]` tesztet arra, hogy az egyszerűsítés nem változtatja meg az eredeti törtet: a 2/4 a `Simplify` hívása után is `2/4`. |
| 5. | Írj egy `[Theory]` tesztet a hibás adatokra, `Assert.Throws` ellenőrzéssel! A sorai: 0/5, −1/5, 5/0, 5/−1. |
| 6. | Keresd meg a két hibát a piros tesztek alapján, és javítsd ki a programot! Egyszerre csak az egyiket javítsd, és utána futtass újra minden tesztet. A teszteken ne változtass. |
| \* | Szorgalmi: készíts `Add(Fraction other)` metódust, amely két tört összegét adja vissza egyszerűsítve! Előbb írd meg a teszteket: 1/2 + 1/3 = 5/6, 1/6 + 1/3 = 1/2, 1/2 + 1/2 = 1. |

**Tipp az 5. feladathoz:** a kivételt dobó hívást lambda kifejezésként kell átadni:

```csharp
Assert.Throws<ArgumentOutOfRangeException>(() => new Fraction(numerator, denominator));
```

**Tipp a 6. feladathoz:** egy tört akkor nem egyszerűsíthető tovább, ha a számlálóját és a nevezőjét a **legnagyobb** közös osztójukkal osztottuk el.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 2. feladat után futtatod a teszteket | 2 teszt, mind zöld |
| a 3. feladat után | 9 teszt, közülük 3 piros: a 4/12, a 12/6 és a 8/8 |
| a 4. feladat után | 10 teszt, továbbra is 3 piros |
| az 5. feladat után | 14 teszt, közülük 4 piros; az új piros üzenete: `No exception was thrown` |
| a 6. feladat végén | 14 teszt, mind zöld |
| a javított programban próbaképp kiveszed a `ToString` metódusból a külön ágat (`if`) | 3 piros: 5/1, 12/6 és 8/8. Utána állítsd vissza! |

## Forrás

Az ötlet a 2014. májusi középszintű informatikai alapismeretek érettségi 3.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2014tavasz_kozep/k_infoism_14maj_fl.pdf). A szöveget átdolgoztuk, a programot és a teszteket mi írtuk hozzá, a feladatot egyszerűsítettük.
