# Adatfájlból osztály: négy beolvasás

**Kezdő feladatsor: négy különböző adatfájl beolvasása saját osztály példányaiba, a típusok és a tipikus hibák gyakorlásával.** Ajánlott idő: 3 óra (az 1. feladat kb. 70 perc, a többi 30–40 perc).

> Pythonban és C#-ban is megoldhatod. Ami nyelvenként eltér, külön szerepel, a közös részekben pedig zárójelben áll, ha valaminek C#-ban más a neve.

A legtöbb konzolos feladat ugyanúgy kezdődik, a vizsgákon is: kapsz egy adatfájlt, ebből osztályt kell írnod, és be kell olvasnod. Ha a beolvasás rossz, az összes további feladat is rossz lesz, akármilyen jól oldod meg. Ezért itt csak ezt gyakoroljuk, négy különböző fájlon. Mindegyik fájlban van valami, amin el lehet csúszni.

Minden feladatnál ugyanaz a menet:

1. **Nézd meg a fájlt**, mielőtt bármit írnál: mi az elválasztó, van-e fejléc, mi van az egyes oszlopokban.
2. **Döntsd el oszloponként a típust.**
3. **Írd meg az osztályt**, benne a `__str__()` (C#-ban: `ToString()`) metódussal.
4. **Olvasd be** a fájlt az osztály példányainak listájába.
5. **Ellenőrizd** a megadott kérdésekkel: ha a számok egyeznek az elvárttal, a beolvasás jó.

## Előkészület

### Pythonban

- **Python 3.15.** Mind a négy feladat külön programfájl legyen, az adatfájljával közös mappában.
- A programfájl elején, konstansban legyen az adatfájl neve, útvonal nélkül:

```python
SOURCE_FILE: str = "products.csv"
```

- Az attribútumok, a változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- A kérdésekre saját ciklussal válaszolj.

### C#-ban

- **.NET 10.** Mind a négy feladat külön konzolos projekt legyen (*Console App* sablon, **nem** *.NET Framework*).
- Az adatfájl a projekt `data` mappájába kerüljön (Solution Explorer: jobb klikk a projekten → *Add → New Folder* → `data`, majd húzd bele a fájlt), és a program így hivatkozzon rá:

```csharp
const string FilePath = @"..\..\..\data\products.csv";
```

- A program a `bin\Debug\net10.0` mappából fut, onnan három szinttel feljebb van a projekt mappája.
- A kérdésekre LINQ-kal vagy ciklussal is válaszolhatsz, most nem ez a lényeg.

## 1. feladat: Webshop termékei (részletes útmutatóval)

**Program:** `products.py` (C#-ban: `ProductsCLI`) · **Fájl:** [`products.csv`](products.csv) · **Osztály:** `Product`

### 1. lépés: nézd meg a fájlt

Nyisd meg a `products.csv` fájlt a kódszerkesztődben vagy a Jegyzettömbben (ne Excelben: az átírja a számokat és a dátumokat). Az eleje:

```csv
Cikkszam,Nev,Kategoria,Ar_Ft,Tomeg_Kg,Keszleten,Felveve,Ertekeles
19949,Szűrőkanál,Konyha,1290,0.09,nem,2025-10-25,5.0
42794,Asztali lámpa,Iroda,11990,1.20,igen,2024-01-03,3.3
85730,Kenyértartó,Konyha,8990,1.75,igen,2025-09-28,3.2
```

Válaszold meg magadnak:

- **Mi választja el az oszlopokat?** Itt vessző (`,`). Ezzel kell darabolni: `split(",")` (C#-ban: `Split(',')`). Ha rossz jelet írsz, a sor egyetlen darabban marad, és már a második oszlopnál `IndexError` (C#-ban: `IndexOutOfRangeException`) állítja meg a programot.
- **Van fejléc?** Igen, az első sor. Ezt be kell olvasni és eldobni, különben a program az `Ar_Ft` szót próbálja számmá alakítani.
- **Mi a tizedesjel?** Pont (`0.09`). Ezt mindig nézd meg: a 3. feladatban már más lesz.
- **Hány oszlop van?** 8, tehát a darabolás után a 0. és a 7. index közötti elemekkel dolgozol.

### 2. lépés: oszloponként a típus

Ez a legfontosabb lépés. Nem az számít, hogy „számnak néz-e ki”, hanem az, hogy **mit fogsz vele csinálni**.

| oszlop | példa | típus | miért |
|---|---|---|---|
| `Cikkszam` | `00731` | `str` (C#-ban: `string`) | Csupa számjegy, de **nem szám**: nem adjuk össze, és a vezető nulla a része. `int`-ként a `00731`-ből `731` lesz, és a „00731” keresése nem talál semmit. Ugyanez igaz az irányítószámra, a telefonszámra és a rendszámra. |
| `Nev` | `Szűrőkanál` | `str` (C#-ban: `string`) | |
| `Kategoria` | `Konyha` | `str` (C#-ban: `string`) | |
| `Ar_Ft` | `1290` | `int` | Egész forint, számolunk vele. |
| `Tomeg_Kg` | `0.09` | `float` (C#-ban: `double`) | Tört szám. |
| `Keszleten` | `igen` | `bool` | Két értéke lehet, a kérdés: „készleten van-e?”. Az `igen` szóból **összehasonlítással** lesz logikai érték. |
| `Felveve` | `2025-10-25` | `date` (C#-ban: `DateOnly`) | Dátum, idő nélkül. Dátumként lehet összehasonlítani („melyik a legutóbbi?”). Szövegként a `2025-10-25` alakúak szerencsére jól rendeződnek, de a `2025.9.5.` vagy a `10/25/2025` alakúak már nem. |
| `Ertekeles` | `5.0` | `float` (C#-ban: `double`) | Tört szám. |

### 3. lépés: az osztály

Az osztály egy termék **felépítését** írja le: minden oszlopból egy adat, a 2. lépésben választott típussal. A nevek angolul, a vizsgákon is így szokás.

### Pythonban

A konstruktor a fájl egy sorát kapja, és ő darabolja fel:

```python
from datetime import date


class Product:
    def __init__(self, row: str) -> None:
        parts: list[str] = row.strip().split(",")
        self.code: str = parts[0]                    # szöveg marad, NEM int()!
        self.name: str = parts[1]
        # … category, price, weight_kg, in_stock, added, rating
```

A `strip()` a sor végéről levágja a sortörést, különben az az utolsó oszlophoz tapadna.

A három „trükkös” oszlop:

```python
        self.weight_kg: float = float(parts[4])      # a float() mindig pontot vár
        self.in_stock: bool = parts[5] == "igen"     # igaz, ha "igen", hamis minden másra
        self.added: date = date.fromisoformat(parts[6])  # az éééé-hh-nn alakot érti
```

A `date` a Python `datetime` moduljából jön, ezért kell a program első sorába az `import`. A `bool(parts[5])` **nem jó**: minden nem üres szöveg igaznak számít, a `"nem"` is.

### C#-ban

A konstruktor a fájl egy sorát kapja, és ő darabolja fel. Az osztály külön fájlba kerüljön (`Product.cs`):

```csharp
class Product
{
    public string Code { get; }
    public string Name { get; }
    // … Category, Price, WeightKg, InStock, Added, Rating

    public Product(string line)
    {
        string[] parts = line.Split(',');
        Code = parts[0];                             // szöveg marad, NEM int.Parse!
        Name = parts[1];
        // … a többi oszlop
    }
}
```

A három „trükkös” oszlop:

```csharp
WeightKg = double.Parse(parts[4], CultureInfo.InvariantCulture);   // a pont a tizedesjel
InStock = parts[5] == "igen";                                      // igaz, ha "igen", hamis minden másra
Added = DateOnly.Parse(parts[6]);                                  // az éééé-hh-nn alakot érti
```

A magyar beállítású gép tizedesvesszőt vár. Az `InvariantCulture` azt mondja a `Parse`-nak: ne a gép beállítását használd, hanem a nemzetközit, amiben a pont a tizedesjel. A használatához a fájl első sora `using System.Globalization;` legyen. (A `parts[4].Replace('.', ',')` is működik magyar gépen, de angol beállítású gépen elromlik.)

A `bool.Parse` csak a `true`/`false` szót érti, az `igen`-t nem, ezért kell az összehasonlítás.

### 4. lépés: az objektum szövegként

Írj metódust, amely a termék **minden** adatát egyetlen szövegben adja vissza. Így bármikor kiírhatod az egész terméket, és ránézésre látod, jó-e a beolvasás.

### Pythonban

A `__str__()` metódust a `print()` magától meghívja, ha objektumot kap: elég annyit írni, hogy `print(product)`.

```python
    def __str__(self) -> str:
        return (f"[{self.code}] {self.name} ({self.category}) {self.price} Ft, "
                f"{self.weight_kg} kg, készleten: {self.in_stock}, "
                f"felvéve: {self.added}, értékelés: {self.rating}")
```

### C#-ban

Írd felül (`override`) a `ToString()` metódust. A kiíráshoz ezután elég a `Console.WriteLine(p)`:

```csharp
public override string ToString() =>
    $"[{Code}] {Name} ({Category}) {Price} Ft, {WeightKg} kg, készleten: {InStock}, felvéve: {Added}, értékelés: {Rating}";
```

### 5. lépés: a beolvasás

### Pythonban

```python
products: list[Product] = []
with open(SOURCE_FILE, encoding="utf-8") as file:
    file.readline()                                  # a fejléc: beolvassuk és eldobjuk
    for line in file:
        products.append(Product(line))
```

Ez a rész mind a négy feladatban szinte ugyanaz: a különbség a konstruktorban van.

### C#-ban

```csharp
const string FilePath = @"..\..\..\data\products.csv";

List<Product> products = [];
using (StreamReader sr = new(FilePath))
{
    sr.ReadLine();                                   // a fejléc: beolvassuk és eldobjuk
    while (!sr.EndOfStream)
    {
        products.Add(new Product(sr.ReadLine()));
    }
}
```

Ez a rész mind a négy feladatban szinte ugyanaz: a különbség a konstruktorban van.

Ha a sor alatt zöld hullámos vonal jelenik meg (figyelmeztetés, például `ReadLine()` lehet `null`), az nem hiba, a program lefordul.

### 6. lépés: ellenőrzés

Először írd ki az összes terméket egy ciklussal, és nézz rá: van-e üres, `0`, `False` vagy furcsa érték ott, ahol nem kellene. Ezután válaszolj a kérdésekre, és vesd össze az eredményt:

| # | kérdés | elvárt eredmény | ha nem ez jön ki |
|---|---|---|---|
| 1. | Hány termék van a fájlban? | 21 | 20: a fejléccel együtt az első terméket is eldobtad |
| 2. | Hány termék van készleten? | 17 | 0 vagy 21: a `Keszleten` oszlop rosszul alakul `bool`-lá |
| 3. | Írd ki a legnehezebb termék adatait! | Súlyzó, 12,5 kg | más termék: a tömeg rosszul olvasódott be, vagy szövegként hasonlítod össze |
| 4. | Mi a neve a `00731` cikkszámú terméknek? | Metszőolló | nincs találat: a cikkszám `int` lett |
| 5. | Írd ki a legutóbb felvett termék adatait! | Teáskanna, 2026. 11. 30. | |

A számok és a dátumok nálad más alakban is megjelenhetnek (például `12.5` vagy `2026-11-30`), ez így jó.

### Gyakori hibák: tünet, ok, javítás

### Pythonban

| tünet | ok | javítás |
|---|---|---|
| `ValueError`, az üzenetben `'Ar_Ft'` vagy más fejlécszó | a fejléc nincs eldobva | a ciklus előtt egy `file.readline()` |
| `ValueError: could not convert string to float`, az üzenetben `'-3,7'` | a `float()` nem érti a tizedesvesszőt | `float(parts[1].replace(",", "."))` |
| minden termék készleten van | a `bool("nem")` értéke `True`, mert a szöveg nem üres | `parts[5] == "igen"` |
| `IndexError: list index out of range` | rossz elválasztó a `split()` hívásban, üres sor a fájlban, vagy rossz oszlopszám | nézd meg a fájlban az elválasztót, az oszlopok számát és a fájl végét |
| kiíráskor fölösleges üres sorok, vagy az utolsó oszlop keresése nem talál semmit | az utolsó oszlop végén ott maradt a sortörés | `row.strip()` a `split()` előtt |
| `<__main__.Product object at 0x…>` jelenik meg | nincs `__str__()` metódus, vagy elírtad a nevét | két-két aláhúzás kell elé és mögé |
| a keresés nem talál semmit | elírt szöveg (kis- és nagybetű, ékezet), vagy számmá alakított azonosító | másold ki az értéket a fájlból; az azonosító legyen `str` |
| `FileNotFoundError` | a fájl nincs a program mappájában, elírtad a nevét, vagy a szerkesztőben nem azt a mappát nyitottad meg | nyisd meg a szerkesztőben azt a mappát, amelyikben a program és az adatfájl van |

### C#-ban

| tünet | ok | javítás |
|---|---|---|
| `FormatException`, az üzenetben `'Ar_Ft'` vagy más fejlécszó | a fejléc nincs eldobva | a ciklus előtt egy `sr.ReadLine();` |
| `FormatException`, az üzenetben `'0.09'` | magyar gépen a `double.Parse` tizedesvesszőt vár | `double.Parse(parts[4], CultureInfo.InvariantCulture)` |
| `FormatException`, `String 'igen' was not recognized as a valid Boolean` | a `bool.Parse` csak `true`/`false`-t ért | `parts[5] == "igen"` |
| `IndexOutOfRangeException` | rossz elválasztó a `Split`-ben, üres sor a fájlban, vagy rossz oszlopszám | nézd meg a fájlban az elválasztót, az oszlopok számát és a fájl végét |
| a szám **tízszer, százszor nagyobb** (például 4,4 helyett 44) | tizedesvesszős adatot `InvariantCulture`-rel olvastál: ott a vessző ezres elválasztó, ezért a program nem hibát jelez, hanem csendben rossz számot ad | vesszős adatnál maradjon a magyar beállítás (sima `double.Parse`) |
| a keresés nem talál semmit | elírt szöveg (kis- és nagybetű, ékezet), vagy számmá alakított azonosító | másold ki az értéket a fájlból; az azonosító legyen `string` |
| a fájl nem található (`FileNotFoundException` vagy `DirectoryNotFoundException`) | a fájl nincs a `data` mappában, vagy elírtad a fájl vagy a mappa nevét | Solution Explorerben ellenőrizd a mappát és a nevet |

## 2. feladat: Futóverseny

**Program:** `race.py` (C#-ban: `RaceCLI`) · **Fájl:** [`race_results.csv`](race_results.csv) · **Osztály:** `Runner`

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
- Az idő nem szám és nem dátum, hanem **időtartam**. Olyan alakban tárold, amelyet össze lehet hasonlítani.
- Akinek **üres** az ideje, az nem ért célba. Az üres szövegből nem lehet időt csinálni, ezt az esetet külön kell kezelned. Gondold végig azt is, mi jelenjen meg annál, aki nem ért célba.

### Pythonban

- Az időt a legegyszerűbb **másodpercben**, egész számként tárolni. Írj hozzá `to_seconds(text: str) -> int` függvényt, amely kettőspontnál darabol: az `"1:37:04"` értéke 5824. Két órán belül az ért célba, akinek az ideje kisebb, mint `2 * 3600`.
- A kiíráshoz a másodpercet vissza kell alakítani. A `//` és a `%` művelettel megkapod az órát, a percet és a másodpercet, a két számjegyet pedig a `:02d` formázás adja: `f"{minutes:02d}"`.
- Az üres időre két jó megoldás van: az attribútum típusa `int | None` (a `None` azt jelenti, hogy „nincs ideje”), vagy egy külön `finished: bool` attribútum. Válassz egyet!
- Ha a `None` mellett döntesz, az összehasonlítás előtt vizsgáld meg: `if runner.seconds is not None`. E nélkül a program `TypeError` hibával áll le.

### C#-ban

- Az időtartam típusa a `TimeSpan`, a `TimeSpan.Parse("1:37:04")` érti ezt az alakot. Időtartamokat össze lehet hasonlítani: `time < TimeSpan.FromHours(2)`.
- Az üres szöveget a `TimeSpan.Parse` nem tudja feldolgozni. Két jó megoldás van: a tulajdonság típusa `TimeSpan?` (a `?` azt jelenti, hogy lehet `null`, vagyis „nincs ideje”), vagy egy külön `bool Finished` tulajdonság. Válassz egyet!

### A 2. feladat ellenőrzése

| # | kérdés | elvárt eredmény |
|---|---|---|
| 1. | Hány induló volt? | 24 |
| 2. | Hányan értek célba, és hányan adták fel? | 21 célba ért, 3 feladta |
| 3. | Írd ki a győztes adatait! (A feladók ne „nyerjenek”!) | #839 Balogh Tímea (N50), 1:28:41 |
| 4. | Hányan értek célba 2 órán belül? | 11 (a pontosan 2:00:00 már nem 2 órán belüli) |
| 5. | Hány női futó indult? | 13 |

## 3. feladat: Novemberi időjárás

**Program:** `weather.py` (C#-ban: `WeatherCLI`) · **Fájl:** [`weather.csv`](weather.csv) · **Osztály:** `DailyWeather`

Egy budapesti mérőállomás novemberi napi adatai, magyar Excelből exportálva. Az eleje:

```csv
Datum;Min_C;Max_C;Csapadek_mm
2026.11.01.;-3,7;1,3;
2026.11.02.;5,9;13,1;0
2026.11.03.;-4,4;-0,9;
2026.11.04.;0,5;4,2;3,2
```

**Figyelj:**

- A dátum magyar alakú, a végén ponttal.
- Itt **vessző** a tizedesjel!
- A hőmérséklet lehet negatív. A mínuszjellel nincs teendőd, a számmá alakítás kezeli.
- Az üres csapadék azt jelenti, hogy **aznap nem mértek**, ami nem ugyanaz, mint a `0` (mértek, és nem esett).
- A fájl végén van egy üres sor. Azt ki kell hagyni, különben a program hibával leáll.

### Pythonban

- A `date.fromisoformat()` ezt a dátumalakot nem érti. A `datetime` modul `datetime` típusának viszont megadhatod a mintát:

```python
from datetime import date, datetime

self.day: date = datetime.strptime(parts[0], "%Y.%m.%d.").date()
```

- A `float()` csak a tizedespontot érti, a vesszőre `ValueError` a válasza. Átalakítás előtt cseréld ki: `float(parts[1].replace(",", "."))`.
- A csapadék típusa legyen `float | None`, az üres mezőből `None`. A `0` és a `None` között az `is None` vizsgálat tesz különbséget.
- Az üres sort a beolvasó ciklusban szűrd ki: `if line.strip() != "":`.

### C#-ban

- Magyar beállítású gépen a `DateOnly.Parse` érti ezt a dátumalakot; ha biztosra akarsz menni: `DateOnly.ParseExact(parts[0], "yyyy.MM.dd.")`.
- Magyar gépen a sima `double.Parse` jó a tizedesvesszőre. Ha az 1. feladatból átmásolod az `InvariantCulture`-t, a program nem áll le, hanem `-3,7` helyett `-37`-et olvas be. Ezt csak az ellenőrzésnél veszed észre.
- A csapadék típusa legyen `double?`, az üres mezőből `null`.
- Az üres sort a beolvasó ciklusban szűrd ki: tedd a sort változóba, és csak akkor hozz létre belőle objektumot, ha `line != ""`.

### A 3. feladat ellenőrzése

| # | kérdés | elvárt eredmény |
|---|---|---|
| 1. | Hány nap adata van a fájlban? | 30 |
| 2. | Írd ki a leghidegebb nap adatait (a legalacsonyabb minimum)! | 2026. 11. 18.: -8,4 és -1,2 °C között, 5,6 mm |
| 3. | Hány napon maradt fagypont alatt a hőmérséklet egész nap (a maximum is 0 °C alatt volt)? | 4 |
| 4. | Hány napon nem mértek csapadékot? | 3 |
| 5. | Mennyi volt a havi csapadék összesen (a nem mért napok nélkül)? Egy tizedesjegyre írd ki! | 32,7 mm |

## 4. feladat: Albérlet-hirdetések (önállóan)

**Program:** `flats.py` (C#-ban: `FlatsCLI`) · **Fájl:** [`flats.txt`](flats.txt) · **Osztály:** `Flat`

Egy hirdetési oldal budapesti albérletei. Most már te döntöd el, mire kell figyelni. Az eleje:

```text
id	district	area_m2	rent_huf	utilities_included	pets	floor
1	XIII.	81	383000	false	N	fsz
2	XI.	32	164000	false	N	5
3	XIII.	34	160000	true	N	1
```

Az oszlopok: azonosító, kerület, alapterület (m²), havi bérleti díj (Ft), benne van-e a rezsi az árban, hozható-e kisállat (`I`/`N`), emelet (`fsz` = földszint).

### A 4. feladat ellenőrzése

| # | kérdés | elvárt eredmény |
|---|---|---|
| 1. | Hány hirdetés van? | 22 |
| 2. | Hány lakás ára tartalmazza a rezsit? | 9 |
| 3. | Mennyi az átlagos négyzetméterár (díj / alapterület), egész forintra? | 5 356 Ft/m² |
| 4. | Írd ki a legolcsóbb XI. kerületi, földszinti lakás adatait! | a 6-os: 38 m², 189 000 Ft |
| 5. | Hány lakásba hozható kisállat? | 6 |

### Ha kész vagy

### Pythonban

A 3. kérdésnél figyeld meg, mi történik, ha a díjat az alapterülettel `/` helyett `//` művelettel osztod el. Mi a különbség, és miért?

### C#-ban

A 3. kérdésnél figyeld meg, mi történik, ha a díjat és az alapterületet `int`-ként osztod el egymással. Mi a különbség, és miért?
