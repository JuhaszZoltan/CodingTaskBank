# Armstrong-számok, előbb a teszt

**Alapvizsga-szintű xUnit-feladat fordított sorrendben: előbb a teszteket írod meg, utána a három hiányzó metódust, lépésről lépésre.** Ajánlott idő: 60 perc.

Egy rejtvényoldal számjegyes játékokat készít. Az egyikhez **Armstrong-számok** kellenek: ezeknél, ha minden számjegyet annyiadik hatványra emelünk, ahány jegyű a szám, és az eredményeket összeadjuk, magát a számot kapjuk.

- A 153 három számjegyű: 1³ + 5³ + 3³ = 1 + 125 + 27 = **153**, tehát Armstrong-szám.
- Az 1634 négy számjegyű: 1⁴ + 6⁴ + 3⁴ + 4⁴ = 1 + 1296 + 81 + 256 = **1634**, tehát ez is az.
- A 154 nem az: 1³ + 5³ + 4³ = 190.

A program váza kész, a lényeg hiányzik belőle. Most te írod meg, de fordított sorrendben: **előbb a tesztet, utána a metódust**. Így a teszt mondja meg, mikor vagy kész.

## A kapott program

A `DigitTools.cs` 0 és 9999 közötti egész számokkal dolgozik:

| metódus | mit ad vissza? | állapot |
|---|---|---|
| `Power(int number, int exponent)` | a szám hatványa | kész, jó |
| `DigitCount(int number)` | hány számjegyből áll a szám; a 0 is egy számjegy | hiányzik |
| `IsArmstrong(int number)` | `true`, ha a szám Armstrong-szám | hiányzik |
| `ArmstrongNumbers(int from, int to)` | a két határ közötti Armstrong-számok listája növekvő sorrendben, a határokat is beleértve; ha nincs ilyen, üres lista | hiányzik |

A hiányzó metódusok most `NotImplementedException` kivételt dobnak: a program lefordul, de a tesztek pirosak lesznek.

## Követelmények

- **.NET 10**, egy solution két projekttel: `NumberGames` (*Console App* sablon, **nem** *.NET Framework*) és `NumberGames.Tests` (*xUnit Test Project* sablon).
- A [`DigitTools.cs`](DigitTools.cs) a `NumberGames` projektbe kerüljön.
- A tesztprojekt hivatkozzon a programra: jobb klikk a `NumberGames.Tests` projekten → *Add → Project Reference…* → `NumberGames`.
- A tesztek a `DigitToolsTests` osztályban legyenek. A nevük három részből álljon: *metódus_helyzet_elvárás*.
- A `Program.cs` tartalma mindegy: a programot most csak a tesztek használják.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készítsd el a két projektet, tedd a helyére a kapott fájlt, és állítsd be a hivatkozást! |
| 2. | Írj egy `[Theory]` tesztet a `DigitCount` metódusra! A sorai: 0, 7, 10, 999, 1000. Futtasd: legyen mind piros. |
| 3. | Írd meg a `DigitCount` metódust! Számolj ciklussal, a számot ne alakítsd szöveggé. Akkor vagy kész, ha mind az öt zöld. |
| 4. | Írj két `[Theory]` tesztet az `IsArmstrong` metódusra: az egyik `Assert.True` ellenőrzéssel (7, 153, 370, 1634), a másik `Assert.False` ellenőrzéssel (10, 100, 154). |
| 5. | Írd meg az `IsArmstrong` metódust! Használd fel benne a `Power` és a `DigitCount` metódust. |
| 6. | Írj három `[Fact]` tesztet az `ArmstrongNumbers` metódusra: 100 és 999 között `153, 370, 371, 407`; 370 és 407 között `370, 371, 407`; 10 és 99 között üres a lista (`Assert.Empty`). |
| 7. | Írd meg az `ArmstrongNumbers` metódust is! |
| \* | Szorgalmi: írj tesztet arra, hogy 1000 és 9999 között pontosan három Armstrong-szám van: 1634, 8208 és 9474. |

**Tipp az 5. feladathoz:** a szám utolsó jegyét a `% 10` adja meg, a `/ 10` pedig levágja. Közben a szám elfogy, ezért az eredeti értékét előtte tedd el egy másik változóba.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 2. feladat után futtatod a teszteket | 5 teszt, mind piros (`NotImplementedException`) |
| a 3. feladat után | 5 teszt, mind zöld |
| a 4. feladat után | 12 teszt, közülük 7 piros |
| az 5. feladat után | 12 teszt, mind zöld |
| a 6. feladat után | 15 teszt, közülük 3 piros |
| a 7. feladat után | 15 teszt, mind zöld |

Ha valahol elakadsz, ezek a gyakori hibák:

| mi lett piros? | mi lehet az oka? |
|---|---|
| `DigitCount`, csak a 0 | a ciklus egyszer sem futott le, ezért 0 jegyet számolt |
| `IsArmstrong`, a 7 és az 1634 | mindig köbre emelsz, nem annyiadik hatványra, ahány jegyű a szám |
| `IsArmstrong`, mind a négy igaz eset | az összeget nem az eredeti számmal hasonlítod össze |
| `ArmstrongNumbers`, a 370 és 407 közötti lista | a felső határ kimaradt |

## Forrás

Az ötlet a 2016. májusi középszintű informatikai alapismeretek érettségi 3.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2016tavasz_kozep/k_infoism_16maj_fl.pdf). A szöveget átdolgoztuk, a programot és a teszteket mi írtuk hozzá, a feladatot egyszerűsítettük.
