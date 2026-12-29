# Kötetszámok római számmal

**Kezdő xUnit-feladat: az első tesztprojekt, `[Fact]` és `[Theory]` tesztek egy kész metódushoz, majd egy elrejtett hiba megkeresése.** Ajánlott idő: 45 perc.

A városi könyvtár régi sorozatainak gerincén római számmal áll a kötetszám, a katalógusba viszont arab számot kell írni. Az átváltót már megírta valaki, és I-től X-ig ki is próbálta. A könyvtáros szerint néhány vaskosabb sorozatnál mégis rossz szám került a katalógusba. Írj teszteket, találd meg velük a hibát, és javítsd ki!

## A kapott program

A `RomanNumeral.cs` egyetlen nyilvános metódusa a `RomanNumeral.ToNumber(string roman)`: a római számot egész számmá alakítja. A szabály:

- a jelek értéke: `I` = 1, `V` = 5, `X` = 10, és a jelek értékét össze kell adni: `VII` = 5 + 1 + 1 = 7;
- ha az `I` egy `V` vagy egy `X` előtt áll, akkor nem hozzáadódik, hanem levonódik: `IV` = 4, `IX` = 9;
- a kis- és a nagybetű egyaránt jó;
- a program csak 1 és 39 közötti számokat kap, és mindig helyesen írt római számot.

A szabály helyes, a programban viszont **egy hiba** van.

## Követelmények

- **.NET 10**, egy solution két projekttel: `RomanNumerals` (*Console App* sablon, **nem** *.NET Framework*) és `RomanNumerals.Tests` (*xUnit Test Project* sablon).
- A [`RomanNumeral.cs`](RomanNumeral.cs) a `RomanNumerals` projektbe kerüljön.
- A tesztprojekt hivatkozzon a programra: jobb klikk a `RomanNumerals.Tests` projekten → *Add → Project Reference…* → `RomanNumerals`.
- A tesztek a `RomanNumeralTests` osztályban legyenek. A nevük három részből álljon: *metódus_helyzet_elvárás*.
- A `Program.cs` tartalma mindegy: a programot most csak a tesztek használják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a két projektet, tedd a helyére a kapott fájlt, és állítsd be a hivatkozást! |
| 2. | Írj három `[Fact]` tesztet: az `I` értéke 1, a `VI` értéke 6, az `IV` értéke 4. A teszt nevéből derüljön ki, melyik szabályt ellenőrzi: például `ToNumber_SmallerSignBeforeBigger_Subtracts`. |
| 3. | Írj egy `[Theory]` tesztet tíz `[InlineData]` sorral, amely I-től X-ig minden számot ellenőriz! |
| 4. | Írj még egy `[Theory]` tesztet a nagyobb számokra! Az elvárt értékeket **a szabály alapján, fejben** számold ki: `XI`, `XIV`, `XVI`, `XIX`, `XX`, `XXIX`, `XXXVIII`, `XXXIX`. |
| 5. | Futtasd a teszteket! Mi a közös a pirosakban, és mennyivel tér el bennük a tényleges érték az elvárttól? Keresd meg ennek alapján a hibát, és javítsd ki a programot! A teszteken ne változtass. |
| 6. | Ellenőrizd a kisbetűket is egy új `[Theory]` teszttel: `xiv` és `Xxi`. |
| \* | Szorgalmi: tudjon a program 89-ig számolni! Az `L` értéke 50, és az `X` is levonódik, ha `L` előtt áll (`XL` = 40). Előbb írd meg a teszteket: `XL`, `XLIV`, `L`, `LXXXIX`. |

**Tipp az 5. feladathoz:** a *Test Explorer* a piros teszt alatt kiírja az elvárt (`Expected`) és a tényleges (`Actual`) értéket. Ha a teszt pirosra vált, előbb mindig azt nézd meg, jól számoltad-e ki az elvárt értéket.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 2. feladat után futtatod a teszteket | 3 teszt, mind zöld |
| a 3. feladat után | 13 teszt, mind zöld: ezért nem vette észre a hibát az, aki csak I-től X-ig próbálta ki |
| a 4. feladat után | 21 teszt, közülük 4 piros |
| az 5. feladat után | 21 teszt, mind zöld |
| a 6. feladat után | 23 teszt, mind zöld |
| a javított programból próbaképp törlöd a `.ToUpper()` hívást | 2 piros: a kisbetűs tesztek. Utána állítsd vissza! |

## Forrás

Az ötlet a 2022. májusi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget átdolgoztuk, a programot és a teszteket mi írtuk hozzá, a feladatot egyszerűsítettük.
