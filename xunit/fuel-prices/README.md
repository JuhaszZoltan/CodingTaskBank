# Benzinkút: két árváltozás között

**Alapvizsga-szintű xUnit-feladat: egy dátumokkal számoló osztály tesztelése `[Theory]` tesztekkel, két elrejtett hiba megkeresése és javítása.** Ajánlott idő: 60 perc.

Egy benzinkút vezetője feljegyzi, melyik napon változott az üzemanyag ára, és arra kíváncsi, mennyi volt a leghosszabb idő, amíg nem kellett átírni az ártáblát. A programja néha gyanús számot mutat: egyszer négy nap jött ki ott, ahol egy teljes hét telt el. A te dolgod, hogy tesztekkel megkeresd, hol hibázik.

## A kapott program

A `PriceCalendar.cs` három metódusa:

| metódus | mit ad vissza? |
|---|---|
| `DaysInMonth(int year, int month)` | hány napos a hónap (február szökőévben 29 napos) |
| `DaysBetween(DateOnly previous, DateOnly current)` | hány nap telt el két árváltozás között; a két nap azonos hónapban vagy két egymást követő hónapban van, és a korábbi az első |
| `LongestGap(List<DateOnly> changes)` | a leghosszabb idő napokban, amíg nem változott az ár; a lista dátum szerint növekvő, és ha kettőnél kevesebb nap van benne, az eredmény 0 |

A program 2001 és 2099 közötti évekkel dolgozik: ezek közül a 4-gyel oszthatók a szökőévek. A szabályok helyesek, a programban viszont **két hiba** van, két különböző metódusban.

## Követelmények

- **.NET 10**, egy solution két projekttel: `FuelPrices` (*Console App* sablon, **nem** *.NET Framework*) és `FuelPrices.Tests` (*xUnit Test Project* sablon).
- A [`PriceCalendar.cs`](PriceCalendar.cs) a `FuelPrices` projektbe kerüljön.
- A tesztprojekt hivatkozzon a programra: jobb klikk a `FuelPrices.Tests` projekten → *Add → Project Reference…* → `FuelPrices`.
- A tesztek a `PriceCalendarTests` osztályban legyenek. A nevük három részből álljon: *metódus_helyzet_elvárás*.
- A `Program.cs` tartalma mindegy: a programot most csak a tesztek használják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a két projektet, tedd a helyére a kapott fájlt, és állítsd be a hivatkozást! |
| 2. | Teszteld a `DaysInMonth` metódust egy `[Theory]` teszttel! Öt sora legyen: 2026 januárja, áprilisa, decembere és februárja, valamint 2028 februárja. |
| 3. | Teszteld a `DaysBetween` metódust egy másik `[Theory]` teszttel, a lenti táblázat hat sorával! A két hiányzó elvárt értéket naptárból vagy fejben számold ki, **ne a programmal**. |
| 4. | Melyik sorok lettek pirosak, és melyik hónapok szerepelnek bennük? Keresd meg a hibát, és javítsd ki! A teszteken ne változtass. |
| 5. | Írj négy `[Fact]` tesztet a `LongestGap` metódushoz: a leghosszabb idő a lista **elején** van; a leghosszabb idő a lista **végén** van; a listában egyetlen nap van; a lista üres. Az első kettőhöz a lenti dátumokat használd. |
| 6. | Keresd meg és javítsd ki a második hibát is! |
| \* | Szorgalmi: működjön a `DaysBetween` akkor is, ha a két nap között több hónap is van (ugyanabban az évben)! Előbb írd meg a tesztet: 2026. január 20. és április 10. között 80 nap telt el. |

A 3. feladat sorai:

| korábbi nap | későbbi nap | eltelt napok |
|---|---|---|
| 2026. március 4. | 2026. március 11. | 7 |
| 2026. július 29. | 2026. augusztus 5. | 7 |
| 2026. április 28. | 2026. május 6. | 8 |
| 2026. január 28. | 2026. február 4. | 7 |
| 2026. február 25. | 2026. március 4. | ? |
| 2028. február 25. | 2028. március 4. | ? |

Az 5. feladat listái:

- a leghosszabb idő az elején: 2026. május 6., május 20., május 27.
- a leghosszabb idő a végén: 2026. május 6., május 13., június 3.

**Tipp a 3. feladathoz:** `DateOnly` nem állhat az `[InlineData]` zárójelében. Add át az évet, a hónapokat és a napokat egész számként, és a dátumokat a tesztben állítsd össze:

```csharp
DateOnly previous = new DateOnly(year, month1, day1);
```

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 2. feladat után futtatod a teszteket | 5 teszt, mind zöld |
| a 3. feladat után | 11 teszt, közülük 4 piros; a július–augusztusi sor zöld, pedig az is két hónapot érint |
| a 4. feladat után | 11 teszt, mind zöld |
| az 5. feladat után | 15 teszt, közülük 1 piros: 21 nap helyett 7 jön ki |
| a 6. feladat után | 15 teszt, mind zöld |
| a javított programban próbaképp törlöd az `&& year % 4 == 0` részt | 2 piros, mindkettő 2026 februárja miatt. Utána állítsd vissza! |

## Forrás

Az ötlet a 2018. októberi középszintű informatika ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018osz_kozep/k_infoism_18okt_fl.pdf). A szöveget átdolgoztuk, a programot és a teszteket mi írtuk hozzá, a feladatot egyszerűsítettük.
