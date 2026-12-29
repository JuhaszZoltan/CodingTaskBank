# Toronyóra

**Középhaladó feladat: kétirányú átváltó, állapot nyilvántartása logikai mezőben, keresés tömbben, vezérlők letiltása.** Ajánlott idő: 60 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

Sok régi toronyóra számlapján római számok állnak I-től XII-ig. Készíts átváltót, amely a római számot arab számmá alakítja, és vissza. Az irányt egy gombbal lehet megfordítani.

**Cél:** a program egyetlen ablakból áll. 1 és 12 között mindkét irányban átvált, jelzi a hibás bemenetet, és felsorolja a sikeres átváltásokat.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `ClockTowerGUI`.
- Egyetlen Form, `FrmClockTower` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `ClockTowerGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `convertButton`, `romanTextBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `ClockTowerGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `romanEntry`, `directionButton`.
- Az elrendezést `Grid` adja. A lista a `Grid` csillagos (`*`) sorába kerüljön: ott megkapja a maradék helyet, és görgethető lesz.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnConvertClicked"`.

## A felület vázlata

### WinFormsban

![A Toronyóra ablakának vázlata a vezérlők helyével](images/clock-tower-sketch.svg)

### WPF-ben

![A Toronyóra ablakának vázlata a vezérlők helyével](images/clock-tower-sketch.svg)

### MAUI-ban

![A Toronyóra telefonos képernyőjének vázlata a vezérlők helyével](images/clock-tower-sketch.maui.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Római szám*, *Arab szám*, *Átváltások:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmClockTower` | Form | Text: `Toronyóra`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtRoman` | TextBox |  |
| `txtArabic` | TextBox | Enabled: `False` |
| `btnDirection` | Button | Text: `→` |
| `btnConvert` | Button | Text: `Átvált` |
| `lstHistory` | ListBox |  |
| `lblCount` | Label | Text: `Sikeres átváltás: 0` |

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Toronyóra`; ResizeMode: `CanMinimize` |
| `romanTextBox` | TextBox |  |
| `arabicTextBox` | TextBox | IsEnabled: `False` |
| `directionButton` | Button | Content: `→` |
| `convertButton` | Button | Content: `Átvált` |
| `historyListBox` | ListBox | Height: `110` |
| `countTextBlock` | TextBlock | Text: `Sikeres átváltás: 0` |

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Toronyóra` |
| `romanEntry` | Entry |  |
| `directionButton` | Button | Text: `→` |
| `arabicEntry` | Entry | IsEnabled: `False` |
| – | Button | Text: `Átvált` |
| `historyCollectionView` | CollectionView |  |
| `countLabel` | Label | Text: `Sikeres átváltás: 0` |

> **Új elem: CollectionView**
>
> A **CollectionView** görgethető lista. Az elemeket nem a vezérlőhöz adod hozzá, hanem egy gyűjteményhez, és a képernyő magától frissül:
>
> ```csharp
> private readonly ObservableCollection<string> history = new();   // using System.Collections.ObjectModel;
>
> // a konstruktorban, az InitializeComponent(); után:
> historyCollectionView.ItemsSource = history;
>
> // új elem felvétele:
> history.Add($"{roman} → {number}");
> ```
>
> Az elemek száma a `history.Count`, minden elemet a `history.Clear();` töröl. Sima `List<string>` ide nem jó, mert az nem szól a képernyőnek, ha változik.

> **Telefonon másképp**
>
> - A két mező és a közöttük lévő gomb egy sorban is elfér: `ColumnDefinitions="*,Auto,*"`.
> - Az arab szám mezőjének ne adj számbillentyűzetet, mert a `Hiba!` szöveg is ide kerül.
> - Amíg egy Entrybe nem írtak semmit, a `Text` értéke `null` lehet. Az üres mezőt így kezeld: `string roman = (romanEntry.Text ?? "").ToUpper();`.

## Segítség

A nyilakat (`→` és `←`) innen is kimásolhatod.

A tizenkét számhoz nem kell tizenkét `if`. Tedd a római számokat sorban egy tömbbe:

```csharp
private readonly string[] romanNumbers =
    ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII"];
```

Az `"I"` helye 0, a `"II"` helye 1, vagyis a szám mindig eggyel nagyobb, mint a helye a tömbben.

## Feladatok

| # | feladat |
|---|---|
| 1. | Az irányt az ablak osztályának egyik logikai (`bool`) mezője tárolja. Induláskor a program rómairól arabra vált: a gombon `→` áll, és csak a római mezőbe lehet írni. |
| 2. | Az irányváltó gomb fordítsa meg az irányt: változzon meg a nyíl, és mindig csak a kiinduló szám mezője legyen aktív. |
| 3. | Irányváltáskor mindkét mező ürüljön ki. |
| 4. | Az *Átvált* gomb `→` iránynál keresse meg a beírt római számot, és a másik mezőbe írja be az arab megfelelőjét. A kisbetűs `ix` is legyen jó. |
| 5. | `←` iránynál a beírt egész számnak megfelelő római szám jelenjen meg. |
| 6. | Hibás bemenetnél (ismeretlen római szám, nem egész szám, 1-nél kisebb vagy 12-nél nagyobb szám, üres mező) az eredmény mezőjében ez álljon: `Hiba!` |
| 7. | A sikeres átváltás kerüljön a listába: `VII → 7` vagy `4 → IV`. A hibás ne kerüljön bele. |
| 8. | A lista alatt látszódjon a darabszám: `Sikeres átváltás: 3`. |

**Időbeosztás (javaslat):** projekt és felület 10 perc · 1–3. feladat 15 perc · 4–6. feladat 25 perc · 7–8. feladat 10 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| `VII`, *Átvált* | `7`; a listában `VII → 7` |
| `ix`, *Átvált* | `9`; a listában `IX → 9` |
| `IIII`, *Átvált* | `Hiba!`; a listában két sor van |
| `XIII`, majd üres mező, *Átvált* | mindkétszer `Hiba!` |
| irányváltás | a gombon `←`; mindkét mező üres; csak az arab mező aktív |
| `4`, *Átvált* | `IV`; a listában `4 → IV`; `Sikeres átváltás: 3` |
| `0`, `13`, majd `öt`, *Átvált* | mindháromszor `Hiba!` |
| `12`, *Átvált* | `XII`; `Sikeres átváltás: 4` |
| irányváltás | a gombon `→`; mindkét mező üres; csak a római mező aktív; a lista megmarad |

A harmadik sikeres átváltás után a program így néz ki:

### WinFormsban

![A Toronyóra ablaka három sikeres átváltás után](images/clock-tower-sample.svg)

### WPF-ben

![A Toronyóra ablaka három sikeres átváltás után](images/clock-tower-sample.svg)

### MAUI-ban

![A Toronyóra képernyője telefonon, három sikeres átváltás után](images/clock-tower-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- Sok toronyórán a négyes `IIII`, nem `IV`. Fogadd el mindkettőt.
- Az *Átvált* gomb az Enter billentyűre is működjön.
- Számolj ki nagyobb római számokat is 1-től 39-ig: a tízeseket és az egyeseket külön vizsgáld.

## Forrás

Az ötlet a 2022. májusi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_kozep/k_infoism_22maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
