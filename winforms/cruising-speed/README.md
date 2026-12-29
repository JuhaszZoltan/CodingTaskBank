# Utazósebesség

**Középhaladó feladat: két beírt szám ellenőrzése, számolás képlettel, tizedesjegyek kiírása és maximumkeresés mezőben.** Ajánlott idő: 60 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

Az utasszállító gépek a hangnál lassabban repülnek, de nem sokkal. Hogy éppen mennyivel, azt a Mach-szám mutatja meg: 0,8 Mach a hangsebesség 80 százaléka. Készíts programot, amely egy repülés távolságából és idejéből kiszámolja az átlagsebességet és a Mach-számot, és gyűjti az eredményeket.

**Cél:** a program egyetlen ablakból áll. Ellenőrzi a beírt adatokat, kiszámolja a sebességet, listába írja a repülést, és megjegyzi a leggyorsabbat.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `CruisingSpeedGUI`.
- Egyetlen Form, `FrmCruisingSpeed` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `CruisingSpeedGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `calculateButton`, `routeTextBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `CruisingSpeedGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `routeEntry`, `fastestLabel`.
- Az elrendezést `Grid` adja. A lista a `Grid` csillagos (`*`) sorába kerüljön: ott megkapja a maradék helyet, és görgethető lesz.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnCalculateClicked"`.

## A felület vázlata

### WinFormsban

![Az Utazósebesség ablakának vázlata a vezérlők helyével](images/cruising-speed-sketch.svg)

### WPF-ben

![Az Utazósebesség ablakának vázlata a vezérlők helyével](images/cruising-speed-sketch.svg)

### MAUI-ban

![Az Utazósebesség telefonos képernyőjének vázlata a vezérlők helyével](images/cruising-speed-sketch.maui.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Útvonal:*, *Távolság (km):*, *Repülési idő (perc):*, *Repülések:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmCruisingSpeed` | Form | Text: `Utazósebesség`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtRoute` | TextBox | PlaceholderText: `honnan–hová` |
| `txtDistance` | TextBox |  |
| `txtMinutes` | TextBox |  |
| `btnCalculate` | Button | Text: `Számol` |
| `lstFlights` | ListBox |  |
| `lblFastest` | Label | Text: `Leggyorsabb: –`; félkövér betűvel (Font → Bold: `True`) |
| `btnClear` | Button | Text: `Törlés` |

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Utazósebesség`; ResizeMode: `CanMinimize` |
| `routeTextBox` | TextBox | ToolTip: `honnan–hová` |
| `distanceTextBox`, `minutesTextBox` | TextBox |  |
| `calculateButton` | Button | Content: `Számol`; IsDefault: `True` |
| `flightsListBox` | ListBox | Height: `120` |
| `fastestTextBlock` | TextBlock | Text: `Leggyorsabb: –`; FontWeight: `Bold` |
| `clearButton` | Button | Content: `Törlés` |

A TextBoxnak a WPF-ben nincs beépített halvány mintaszövege, helyette az útvonal mezője fölött megálló egérnél jelenik meg a segítség (`ToolTip`). Az `IsDefault="True"` beállítású gomb az Enter billentyűre is működik. A hibás szöveget a `Focus()` és a `SelectAll()` együtt jelöli ki.

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Utazósebesség` |
| `routeEntry` | Entry | Placeholder: `honnan–hová` |
| `distanceEntry`, `minutesEntry` | Entry | Keyboard: `Numeric` |
| – | Button | Text: `Számol` |
| `flightsCollectionView` | CollectionView | sablonnal, lásd lent |
| `fastestLabel` | Label | Text: `Leggyorsabb: –`; FontAttributes: `Bold` |
| – | Button | Text: `Törlés` |

> **Új elem: CollectionView**
>
> A **CollectionView** görgethető lista. Az elemeket nem a vezérlőhöz adod hozzá, hanem egy gyűjteményhez, és a képernyő magától frissül:
>
> ```csharp
> private readonly ObservableCollection<string> flights = new();   // using System.Collections.ObjectModel;
>
> // a konstruktorban, az InitializeComponent(); után:
> flightsCollectionView.ItemsSource = flights;
>
> // új elem felvétele:
> flights.Add("…");
> ```
>
> Az elemek száma a `flights.Count`, minden elemet a `flights.Clear();` töröl. Sima `List<string>` ide nem jó, mert az nem szól a képernyőnek, ha változik.

> **Új elem: sablon a hosszú sorokhoz**
>
> Egy repülés sora hosszabb, mint a telefon szélessége. A lista sablonjában te mondod meg, milyen vezérlő jelenítsen meg egy elemet. A Label a hosszú szöveget több sorba töri:
>
> ```xml
> <CollectionView x:Name="flightsCollectionView">
>     <CollectionView.ItemTemplate>
>         <DataTemplate x:DataType="x:String">
>             <Label Text="{Binding .}" Padding="0,6" />
>         </DataTemplate>
>     </CollectionView.ItemTemplate>
> </CollectionView>
> ```
>
> A `{Binding .}` magát az elemet jelenti, itt a kész szöveget.

> **Telefonon másképp**
>
> - **1., 2. és 5. feladat:** `MessageBox` helyett: `await DisplayAlertAsync("Hiányzó adat", "…", "Rendben");` Ikonja nincs. Az `await` miatt a metódus elé `async` kell: `private async void OnCalculateClicked(object? sender, EventArgs e)`.
> - **2. feladat:** a hibás szöveget nem kell kijelölni. Maradjon meg, és a kurzor kerüljön vissza abba a mezőbe, például `distanceEntry.Focus();`.
> - **Hibás szám:** a számbillentyűzeten nincsenek betűk. Ahol az *Ellenőrizd* táblázat a `sok` szót írja be, ott te írj tizedes számot, vagy hagyd üresen a mezőt.
> - Az útvonalba gondolatjel helyett kötőjelet is írhatsz.
> - A tizedesvessző a telefon nyelvétől függ: angol nyelvű telefonon `0.53 Mach` jelenik meg, ez nem hiba.

## A számolás

- átlagsebesség (km/h) = távolság (km) / repülési idő (óra)
- Mach-szám = átlagsebesség / 1060

Az 1060 km/h a hang közelítő sebessége utazómagasságban. A felhasználó percet ír be, a képletben viszont óra szerepel: a váltásnál vigyázz, mert két `int` osztásakor a tizedesrész elvész.

A kiíráskor a tizedesjegyek számát a szövegen belül adhatod meg: `{speed:F0}` egész számra, `{mach:F2}` két tizedesjegyre kerekít.

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Számol* gomb olvassa be a három adatot. Ha az útvonal üres, jelenjen meg hibaüzenet (`MessageBox`, hiba ikonnal), és más ne történjen. |
| 2. | Ha a távolság vagy a repülési idő nem pozitív egész szám, hibaüzenet mondja meg, melyik adat hibás. A beírt szövegek maradjanak meg, a hibás legyen kijelölve. |
| 3. | Ha minden adat jó, a program számolja ki az átlagsebességet és a Mach-számot. |
| 4. | Az eredmény kerüljön a listába ebben a formában: `Budapest–London: 1450 km, 155 perc, 561 km/h, 0,53 Mach`. |
| 5. | Ha a Mach-szám eléri az 1-et, valószínűleg elírás történt. Ilyenkor a listába ne kerüljön semmi, hanem figyelmeztető üzenet jelenjen meg a kiszámolt sebességgel. |
| 6. | Sikeres számolás után mindhárom mező ürüljön ki, és a kurzor kerüljön az útvonal mezőbe. |
| 7. | A lista alatt mindig látszódjon a leggyorsabb repülés: `Leggyorsabb: Budapest–London, 561 km/h`. A legnagyobb sebességet az ablak osztályának egyik mezőjében tartsd nyilván. |
| 8. | A *Törlés* gomb ürítse ki a listát, és állítsa vissza a *Leggyorsabb: –* feliratot. Az utána beírt repülésekkel az összehasonlítás elölről kezdődjön. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–2. feladat 15 perc · 3–5. feladat 15 perc · 6–8. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| üres útvonallal *Számol* | hibaüzenet, a lista üres marad |
| `Budapest–London`, `sok`, `155`, *Számol* | hibaüzenet a távolságról, a `sok` szöveg kijelölve |
| a távolság `1450`, az idő `0`, *Számol* | hibaüzenet a repülési időről |
| az idő `155`, *Számol* | `Budapest–London: 1450 km, 155 perc, 561 km/h, 0,53 Mach`; `Leggyorsabb: Budapest–London, 561 km/h`; a mezők üresek |
| `Budapest–Dubaj`, `3970`, `330` | `Budapest–Dubaj: 3970 km, 330 perc, 722 km/h, 0,68 Mach`; ez lett a leggyorsabb |
| `Budapest–Bécs`, `215`, `45` | `Budapest–Bécs: 215 km, 45 perc, 287 km/h, 0,27 Mach`; a leggyorsabb nem változik |
| `Budapest–Róma`, `810`, `40` | figyelmeztetés: 1215 km/h; a listában továbbra is három sor van |
| *Törlés* | üres lista, `Leggyorsabb: –` |
| `Budapest–Bécs`, `215`, `45` | `Leggyorsabb: Budapest–Bécs, 287 km/h` |

A távolságok és az idők kerekített, kitalált értékek. A program három repülés után így néz ki:

### WinFormsban

![Az Utazósebesség ablaka három repülés után](images/cruising-speed-sample.svg)

### WPF-ben

![Az Utazósebesség ablaka három repülés után](images/cruising-speed-sample.svg)

### MAUI-ban

![Az Utazósebesség képernyője telefonon, három repülés után](images/cruising-speed-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- Írd ki a repülések összes távolságát és az átlagsebességüket is.
- A távolság legyen tizedes szám, és a program fogadja el a pontot és a vesszőt is.
- A lista egy sorára duplán kattintva az a repülés törlődjön.

## Forrás

Az ötlet a 2023. májusi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_kozep/k_infoism_23maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
