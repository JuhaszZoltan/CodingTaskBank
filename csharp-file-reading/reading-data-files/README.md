# Adatfájlból osztály: négy beolvasás

**Kezdő feladatsor: négy különböző adatfájl beolvasása saját osztály példányaiba, a típusok és a tipikus hibák gyakorlásával.** Ajánlott idő: 3 óra (az 1. feladat kb. 70 perc, a többi 30–40 perc).

A legtöbb konzolos feladat ugyanúgy kezdődik, a technikusi vizsgán is: kapsz egy adatfájlt, ebből osztályt kell írnod, és be kell olvasnod. Ha a beolvasás rossz, az összes további feladat is rossz lesz, akármilyen jó a lekérdezés. Ezért itt csak ezt gyakoroljuk, négy különböző fájlon. Mindegyik fájlban van valami, amin el lehet csúszni.

Minden feladatnál ugyanaz a menet:

1. **Nézd meg a fájlt**, mielőtt bármit írnál: mi az elválasztó, van-e fejléc, mi van az egyes oszlopokban.
2. **Döntsd el oszloponként a C# típust.**
3. **Írd meg az osztályt**, és írd felül (`override`) a `ToString()` metódust.
4. **Olvasd be** a fájlt az osztály példányainak listájába.
5. **Ellenőrizd** a megadott lekérdezésekkel: ha a számok egyeznek az elvárttal, a beolvasás jó.

A lekérdezéseket megírhatod LINQ-kal vagy ciklussal is, most nem ez a lényeg.

Mind a négy feladat külön projekt legyen. Az adatfájl a projekt `data` mappájába kerüljön (Solution Explorer: jobb klikk a projekten → *Add → New Folder* → `data`, majd húzd bele a fájlt), és a program így hivatkozzon rá:

```csharp
const string FilePath = @"..\..\..\data\products.csv";
```

(A program a `bin\Debug\net10.0` mappából fut, onnan három szinttel feljebb van a projekt mappája.)

## 1. feladat: Webshop termékei (részletes útmutatóval)

**Projekt:** `ProductsCLI` · **Fájl:** [`products.csv`](products.csv) · **Osztály:** `Product`

### 1. lépés: nézd meg a fájlt

Nyisd meg a `products.csv`-t a Visual Studióban vagy a Jegyzettömbben (ne Excelben: az átírja a számokat és a dátumokat). Az eleje:

```csv
Cikkszam,Nev,Kategoria,Ar_Ft,Tomeg_Kg,Keszleten,Felveve,Ertekeles
19949,Szűrőkanál,Konyha,1290,0.09,nem,2025-10-25,5.0
42794,Asztali lámpa,Iroda,11990,1.20,igen,2024-01-03,3.3
85730,Kenyértartó,Konyha,8990,1.75,igen,2025-09-28,3.2
```

Válaszold meg magadnak:

- **Mi választja el az oszlopokat?** Itt vessző (`,`). Ez kerül a `Split(',')`-be. Ha rossz jelet írsz, a `Split` egyetlen darabot ad vissza, és a `t[1]`-nél `IndexOutOfRangeException` jön.
- **Van fejléc?** Igen, az első sor. Ezt be kell olvasni és eldobni, különben a program a `Cikkszam` szót próbálja számmá alakítani.
- **Mi a tizedesjel?** Pont (`0.09`). Ez fontos, mert a magyar beállítású gép tizedesvesszőt vár.
- **Hány oszlop van?** 8, tehát a `Split` után `t[0]`…`t[7]`.

### 2. lépés: oszloponként a típus

Ez a legfontosabb lépés. Nem az számít, hogy „számnak néz-e ki”, hanem az, hogy **mit fogsz vele csinálni**.

| oszlop | példa | C# típus | miért |
|---|---|---|---|
| `Cikkszam` | `00731` | `string` | Csupa számjegy, de **nem szám**: nem adjuk össze, és a vezető nulla része. `int`-ként a `00731`-ből `731` lesz, és a „00731” keresése nem talál semmit. Ugyanez igaz az irányítószámra, telefonszámra, rendszámra. |
| `Nev` | `Szűrőkanál` | `string` | |
| `Kategoria` | `Konyha` | `string` | |
| `Ar_Ft` | `1290` | `int` | Egész forint, számolunk vele. |
| `Tomeg_Kg` | `0.09` | `double` | Tört szám. A fájlban **ponttal**, lásd lent. |
| `Keszleten` | `igen` | `bool` | Két értéke lehet, kérdés: „készleten van-e?”. A `bool.Parse` csak a `true`/`false` szót érti, az `igen`-t nem: **összehasonlítással** csinálj belőle `bool`-t. |
| `Felveve` | `2025-10-25` | `DateOnly` | Dátum, idő nélkül. Dátumként lehet összehasonlítani („melyik a legutóbbi?”). Szövegként a `2025-10-25` alakúak szerencsére jól rendeződnek, de a `2025.9.5.` vagy a `10/25/2025` alakúak már nem. |
| `Ertekeles` | `5.0` | `double` | Tört szám, ponttal. |

### 3. lépés: az osztály

Az osztály egy termék **felépítését** írja le: minden oszlopból egy tulajdonság, a 2. lépésben választott típussal. A nevek angolul, a vizsgán is így szokás:

```csharp
class Product
{
    public string Code { get; set; }
    public string Name { get; set; }
    // … Category, Price, WeightKg, InStock, Added, Rating
}
```

### 4. lépés: `ToString()`

Írd felül a `ToString()` metódust, hogy **minden** adat benne legyen. Így bármikor kiírhatod a teljes terméket egy `Console.WriteLine(p)`-vel, és ránézésre látod, jó-e a beolvasás:

```csharp
public override string ToString() =>
    $"[{Code}] {Name} ({Category}) {Price} Ft, {WeightKg} kg, készleten: {InStock}, felvéve: {Added}, értékelés: {Rating}";
```

### 5. lépés: a beolvasás

```csharp
using System.Globalization;

const string FilePath = @"..\..\..\data\products.csv";

List<Product> products = [];
using (StreamReader sr = new(FilePath))
{
    sr.ReadLine();                                   // a fejléc: beolvassuk és eldobjuk
    while (!sr.EndOfStream)
    {
        string[] t = sr.ReadLine().Split(',');
        products.Add(new Product
        {
            Code = t[0],                             // szöveg marad, NEM int.Parse!
            Name = t[1],
            // … a többi oszlop
        });
    }
}
```

A három „trükkös” oszlop:

```csharp
WeightKg = double.Parse(t[4], CultureInfo.InvariantCulture),   // a pont a tizedesjel
InStock  = t[5] == "igen",                                     // igaz, ha "igen", hamis minden másra
Added    = DateOnly.Parse(t[6]),                               // az éééé-hh-nn alakot érti
```

Az `InvariantCulture` azt mondja a `Parse`-nak: ne a gép magyar beállítását használd, hanem a nemzetközit, amiben a pont a tizedesjel. (A `t[4].Replace('.', ',')` is működik magyar gépen, de angol beállítású gépen elromlik.)

Ha a sor alatt zöld hullámos vonal jelenik meg (figyelmeztetés, például `ReadLine()` lehet `null`), az nem hiba, a program lefordul.

### 6. lépés: ellenőrzés

Először írd ki az összes terméket egy `foreach`-csel, és nézz rá: van-e üres, `0`, `False` vagy furcsa érték ott, ahol nem kellene. Ezután írd meg a lekérdezéseket, és vesd össze az eredményt:

| # | lekérdezés | elvárt eredmény | ha nem ez jön ki |
|---|---|---|---|
| 1. | Hány termék van a fájlban? | 21 | 20: a fejléccel együtt az első terméket is eldobtad |
| 2. | Hány termék van készleten? | 17 | 0 vagy 21: a `Keszleten` oszlop rosszul alakul `bool`-lá |
| 3. | Írd ki a legnehezebb termék adatait! | Súlyzó, 12,5 kg | más termék: a tömeg rosszul olvasódott be (lásd a lenti táblázatot) |
| 4. | Mi a neve a `00731` cikkszámú terméknek? | Metszőolló | nincs találat: a cikkszám `int` lett |
| 5. | Írd ki a legutóbb felvett termék adatait! | Teáskanna, 2026. 11. 30. | |

### Gyakori hibák: tünet, ok, javítás

| tünet | ok | javítás |
|---|---|---|
| `FormatException`, az üzenetben `'Cikkszam'` vagy más fejlécszó | a fejléc nincs eldobva | a ciklus előtt egy `sr.ReadLine();` |
| `FormatException`, az üzenetben `'0.09'` | magyar gépen a `double.Parse` tizedesvesszőt vár | `double.Parse(t[4], CultureInfo.InvariantCulture)` |
| `FormatException`, `String 'igen' was not recognized as a valid Boolean` | a `bool.Parse` csak `true`/`false`-t ért | `t[5] == "igen"` |
| `IndexOutOfRangeException` | rossz elválasztó a `Split`-ben, vagy rossz oszlopszám | nézd meg a fájlban az elválasztót és az oszlopok számát |
| a szám **tízszer, százszor nagyobb** (például 4,4 helyett 44) | tizedesvesszős adatot `InvariantCulture`-rel olvastál: ott a vessző ezres elválasztó, ezért a program nem hibát jelez, hanem csendben rossz számot ad | vesszős adatnál maradjon a magyar beállítás (sima `double.Parse`) |
| a keresés nem talál semmit | elírt szöveg (kis- és nagybetű, ékezet), vagy számmá alakított azonosító | másold ki az értéket a fájlból; azonosító legyen `string` |
| a fájl nem található (`FileNotFoundException` vagy `DirectoryNotFoundException`) | a fájl nincs a `data` mappában, vagy elírtad a fájl vagy a mappa nevét | Solution Explorerben ellenőrizd a mappát és a nevet |

## 2. feladat: Futóverseny

**Projekt:** `RaceCLI` · **Fájl:** [`race_results.csv`](race_results.csv) · **Osztály:** `Runner`

Egy félmaratoni futóverseny eredménylistája. Az eleje:

```csv
Rajtszam;Nev;Kategoria;Ido
535;Oláh Sándor;F20;1:37:04
438;Balogh Ferenc;F50;1:59:00
839;Balogh Tímea;N50;1:28:41
521;Szabó Eszter;N35;2:22:45
452;Varga Ferenc;F35;
```

A kategória első betűje a nem (`F` férfi, `N` nő), a szám a korcsoport. Az idő óra:perc:másodperc.

**Figyelj:**

- Mi az elválasztó? (Nem vessző.)
- Az idő nem szám és nem dátum, hanem **időtartam**: erre a C#-ban a `TimeSpan` való, a `TimeSpan.Parse("1:37:04")` érti ezt az alakot. Időtartamokat össze lehet hasonlítani: `time < TimeSpan.FromHours(2)`.
- Akinek **üres** az ideje, az nem ért célba. Az üres szöveget a `TimeSpan.Parse` nem tudja feldolgozni. Két jó megoldás: a tulajdonság típusa `TimeSpan?` (a `?` azt jelenti, hogy lehet `null`, vagyis „nincs ideje”), vagy egy külön `bool Finished` tulajdonság. Válassz egyet, és gondold végig, mi legyen a `ToString()`-ben annál, aki nem ért célba.

**Ellenőrizd:**

| # | lekérdezés | elvárt eredmény |
|---|---|---|
| 1. | Hány induló volt? | 24 |
| 2. | Hányan értek célba, és hányan adták fel? | 21 célba ért, 3 feladta |
| 3. | Írd ki a győztes adatait! (A feladók ne „nyerjenek”!) | #839 Balogh Tímea (N50), 1:28:41 |
| 4. | Hányan értek célba 2 órán belül? | 11 (a pontosan 2:00:00 már nem 2 órán belüli) |
| 5. | Hány női futó indult? | 13 |

## 3. feladat: Novemberi időjárás

**Projekt:** `WeatherCLI` · **Fájl:** [`weather.csv`](weather.csv) · **Osztály:** `DailyWeather`

Egy budapesti mérőállomás novemberi napi adatai, magyar Excelből exportálva. Az eleje:

```csv
Datum;Min_C;Max_C;Csapadek_mm
2026.11.01.;-3,7;1,3;
2026.11.02.;5,9;13,1;0
2026.11.03.;-4,4;-0,9;
2026.11.04.;0,5;4,2;3,2
```

**Figyelj:**

- A dátum magyar alakú, a végén ponttal. Magyar beállítású gépen a `DateOnly.Parse` érti; ha biztosra akarsz menni: `DateOnly.ParseExact(t[0], "yyyy.MM.dd.")`.
- Itt **vessző** a tizedesjel! Magyar gépen a sima `double.Parse` jó. Ha az 1. feladatból átmásolod az `InvariantCulture`-t, a program nem áll le, hanem `-3,7` helyett `-37`-et olvas be. Ezt csak az ellenőrzésnél veszed észre.
- A hőmérséklet lehet negatív: ezt a `double.Parse` gond nélkül kezeli.
- Az üres csapadék azt jelenti, hogy **aznap nem mértek**, ami nem ugyanaz, mint a `0` (mértek, és nem esett). Ezért a csapadék típusa legyen `double?`, az üres mezőből `null`.
- A fájl végén van egy üres sor. Azt ki kell hagyni, különben a `Parse` hibát dob rá.

**Ellenőrizd:**

| # | lekérdezés | elvárt eredmény |
|---|---|---|
| 1. | Hány nap adata van a fájlban? | 30 |
| 2. | Írd ki a leghidegebb nap adatait (a legalacsonyabb minimum)! | 2026. 11. 18.: -8,4 és -1,2 °C között, 5,6 mm |
| 3. | Hány napon maradt fagypont alatt a hőmérséklet egész nap (a maximum is 0 °C alatt volt)? | 4 |
| 4. | Hány napon nem mértek csapadékot? | 3 |
| 5. | Mennyi volt a havi csapadék összesen (a nem mért napok nélkül)? | 32,7 mm |

## 4. feladat: Albérlet-hirdetések (önállóan)

**Projekt:** `FlatsCLI` · **Fájl:** [`flats.txt`](flats.txt) · **Osztály:** `Flat`

Egy hirdetési oldal budapesti albérletei. Most már te döntöd el, mire kell figyelni. Az eleje:

```text
id	district	area_m2	rent_huf	utilities_included	pets	floor
1	XIII.	81	383000	false	N	fsz
2	XI.	32	164000	false	N	5
3	XIII.	34	160000	true	N	1
```

Az oszlopok: azonosító, kerület, alapterület (m²), havi bérleti díj (Ft), benne van-e a rezsi az árban, hozható-e kisállat (`I`/`N`), emelet (`fsz` = földszint).

**Ellenőrizd:**

| # | lekérdezés | elvárt eredmény |
|---|---|---|
| 1. | Hány hirdetés van? | 22 |
| 2. | Hány lakás ára tartalmazza a rezsit? | 9 |
| 3. | Mennyi az átlagos négyzetméterár (díj / alapterület), egész forintra? | 5 356 Ft/m² |
| 4. | Írd ki a legolcsóbb XI. kerületi, földszinti lakás adatait! | a 6-os: 38 m², 189 000 Ft |
| 5. | Hány lakásba hozható kisállat? | 6 |

**Ha kész vagy:** a 3. lekérdezésnél figyeld meg, mi történik, ha a díjat és az alapterületet `int`-ként osztod el egymással. Mi a különbség, és miért?
