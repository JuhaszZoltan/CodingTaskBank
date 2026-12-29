# Bingókártya

**Középhaladó feladat: vezérlők létrehozása futás közben, véletlen számok ismétlés nélkül, nyerés vizsgálata, mentés fájlba.** Ajánlott idő: 75 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

A bingóhoz mindenkinek más kártya kell. Egy klub eddig kézzel írta őket, és többször előfordult, hogy egy szám kétszer került ugyanarra a kártyára. Készíts programot, amely szabályos kártyát állít elő, játék közben jelölni is lehet rajta, és szól, ha megvan a bingó.

**Cél:** a program egyetlen ablakból áll. Gombnyomásra új, véletlen kártyát készít, a mezőket kattintással lehet megjelölni, a nyerést a program veszi észre, a kártyát pedig fájlba lehet menteni.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `BingoCardGUI`.
- Egyetlen Form, `FrmBingoCard` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- A kártya számai, a jelölések és a nyerés szabálya külön osztályba kerüljön (például `BingoCard`), amely nem használ vezérlőt.
- A mentett fájl az elindított program mappájába kerül: `bin\Debug\net10.0-windows`.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `BingoCardGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `newButton`, `fileNameTextBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- A kártya számai, a jelölések és a nyerés szabálya külön osztályba kerüljön (például `BingoCard`), amely nem használ vezérlőt.
- A mentett fájl az elindított program mappájába kerül: `bin\Debug\net10.0-windows`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `BingoCardGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `cardGrid`, `fileNameEntry`.
- Az elrendezést `VerticalStackLayout` és `Grid` adja.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnNewClicked"`.
- A kártya számai, a jelölések és a nyerés szabálya külön osztályba kerüljön (például `BingoCard`), amely nem használ vezérlőt.

## A felület vázlata

### WinFormsban

![A Bingókártya ablakának vázlata a vezérlők helyével](images/bingo-card-sketch.svg)

### WPF-ben

![A Bingókártya ablakának vázlata a vezérlők helyével](images/bingo-card-sketch.svg)

### MAUI-ban

![A Bingókártya telefonos képernyőjének vázlata a vezérlők helyével](images/bingo-card-sketch.maui.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A huszonöt mezőt a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `FrmBingoCard` | Form | Text: `Bingókártya`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `btnNew` | Button | Text: `Új kártya` |
| `pnlCard` | Panel | AutoSize: `True`; üres, ebbe kerülnek a mezők |
| `lblBingo` | Label | üres szöveg; ForeColor: `Firebrick` |
| `txtFileName` | TextBox | Text: `bingo.txt` |
| `btnSave` | Button | Text: `Mentés`; Enabled: `False` |

> **Új elem: vezérlők létrehozása futás közben**
>
> A mezőket kódból hozod létre, és egy Panelre teszed őket. A helyüket neked kell kiszámolnod, a Panel bal felső sarkától:
>
> ```csharp
> Button cell = new();
> cell.Size = new Size(CellSize, CellSize);
> cell.Location = new Point(column * CellSize, row * CellSize);
> cell.FlatStyle = FlatStyle.Flat;
> cell.Click += Cell_Click;
> pnlCard.Controls.Add(cell);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = pnlCard.Controls.IndexOf((Button)sender!);`
> - Ha soronként, balról jobbra adod hozzá a mezőket, az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A mező színét a `BackColor` adja.
> - A régi mezőket ciklussal távolítsd el: amíg a `pnlCard.Controls.Count` nagyobb nullánál, hívd meg a `pnlCard.Controls[0].Dispose();` utasítást. Ez a Panelről is leveszi a gombot. A `Clear()` csak leveszi őket, de a memóriában maradnak.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A huszonöt mezőt a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Bingókártya`; ResizeMode: `CanMinimize` |
| `newButton` | Button | Content: `Új kártya` |
| `cardGrid` | UniformGrid | Rows: `5`; Columns: `5`; induláskor üres |
| `bingoTextBlock` | TextBlock | üres szöveg; Foreground: `Firebrick` |
| `fileNameTextBox` | TextBox | Text: `bingo.txt` |
| `saveButton` | Button | Content: `Mentés`; IsEnabled: `False` |

> **Új elem: vezérlők létrehozása futás közben**
>
> A `UniformGrid` egyforma cellákra osztja a helyet, és sorban, balról jobbra tölti fel őket. A mezőket kódból teszed bele:
>
> ```csharp
> Button button = new();
> button.Click += CellButton_Click;
> cardGrid.Children.Add(button);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = cardGrid.Children.IndexOf((Button)sender);`
> - Az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A régi mezőket a `cardGrid.Children.Clear();` távolítja el.
> - A gyári gomb kék lesz, amikor fölötte áll az egér, és eltakarja a beállított háttérszínt. Ha ez zavar, a gomb `Template` tulajdonságával adhatsz neki saját, egyszerű kinézetet.

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre. A huszonöt mezőt a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Bingókártya` |
| – | Button | Text: `Új kártya` |
| `cardGrid` | Grid | RowDefinitions és ColumnDefinitions: `*,*,*,*,*`; HeightRequest: `320`; induláskor üres |
| `bingoLabel` | Label | üres szöveg; TextColor: `Firebrick`; HeightRequest: `40` |
| `fileNameEntry` | Entry | Text: `bingo.txt` |
| `saveButton` | Button | Text: `Mentés`; IsEnabled: `False` |

> **Új elem: vezérlők létrehozása futás közben**
>
> A mezőket kódból teszed a `Grid` celláiba. Vigyázz a sorrendre: előbb az oszlop, utána a sor.
>
> ```csharp
> Button button = new() { Padding = 0 };
> button.Clicked += OnCellClicked;
> cardGrid.Add(button, column, row);
> ```
>
> - A gyári gomb belső margója nagy, a kis mezőben nem maradna hely a számnak. Ezért kell a `Padding = 0`.
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre koppintottak, azt a `sender` mondja meg: `Button button = (Button)sender!;`
> - A gomb helye: `int row = Grid.GetRow(button);` és `int column = Grid.GetColumn(button);`
> - A mező színét a `BackgroundColor`, a számét a `TextColor` adja, például `Colors.Gold` és `Colors.Black`. Mindkettőt állítsd be, hogy sötét témában is olvasható legyen.
> - A régi mezőket a `cardGrid.Clear();` távolítja el.

> **Telefonon másképp**
>
> - **7. feladat:** az app csak a saját mappájába írhat, ezért a fájl teljes útvonala: `Path.Combine(FileSystem.AppDataDirectory, fileNameEntry.Text)`. Ezt a mappát a telefon fájlkezelője nem mutatja. A sikeres mentés üzenetében ezért a visszaolvasott fájl tartalma is jelenjen meg (`File.ReadAllText`), így ellenőrizheted az öt sort.
> - **7. és 8. feladat:** üzenetablak helyett: `await DisplayAlertAsync("Mentés", "…", "Rendben");` Az `await` miatt a metódus elé `async` kell: `private async void OnSaveClicked(object? sender, EventArgs e)`.

## A kártya szabályai

| oszlop | milyen számok lehetnek benne? |
|---|---|
| 1. | 1–15 |
| 2. | 16–30 |
| 3. | 31–45 |
| 4. | 46–60 |
| 5. | 61–75 |

- Egy szám legfeljebb egyszer szerepelhet a kártyán.
- A középső mezőben `X` áll. Ez mindenkinek találat, a jelölését nem lehet levenni.
- **Bingó:** egy teljes sor, egy teljes oszlop vagy valamelyik átló minden mezője meg van jelölve.

## Segítség

Az ismétlés nélküli húzáshoz tedd egy listába az oszlop tizenöt lehetséges számát. Húzz egy véletlen helyet a listából, írd be az ott álló számot a kártyára, majd vedd ki a listából a `RemoveAt` metódussal. Amit kivettél, azt többé nem húzhatod ki.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts osztályt a kártyának. A konstruktora a szabályok szerint töltse fel a számokat, és a középső mezőt jelölje meg. |
| 2. | Az *Új kártya* gomb készítsen új kártyát, és hozza létre a hozzá tartozó huszonöt mezőt. A régi mezők tűnjenek el. |
| 3. | Egy mezőre kattintva a mező legyen megjelölt (sárga háttér), újabb kattintásra ismét jelöletlen. A középső mező maradjon mindig jelölt. |
| 4. | Írj metódust, amely eldönti, van-e bingó a kártyán: vizsgálja a sorokat, az oszlopokat és a két átlót. |
| 5. | Minden kattintás után frissüljön a felirat: ha van bingó, `BINGÓ!` álljon ott, különben legyen üres. Ha a felhasználó leveszi az egyik jelölést, a felirat tűnjön el. |
| 6. | A *Mentés* gomb csak akkor legyen aktív, ha már van kártya. |
| 7. | Mentéskor a kártya öt sorban, pontosvesszőkkel kerüljön a megadott nevű fájlba, a középső helyen `X` betűvel: `10;23;X;58;74`. A mentés sikeréről üzenetablak tájékoztasson. |
| 8. | Ha a fájlnév üres, vagy a mentés nem sikerül (például nem létezik a mappa), hibaüzenet jelenjen meg, és a program fusson tovább. |

**Időbeosztás (javaslat):** projekt és felület 10 perc · 1–2. feladat 25 perc · 3–5. feladat 25 perc · 6–8. feladat 15 perc.

## Ellenőrizd

A számok minden futáskor mások, ezért a mezőket a helyükkel adjuk meg. A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | nincsenek mezők; a *Mentés* gomb inaktív |
| *Új kártya* | 25 mező; minden oszlop a saját tartományából való számokkal, ismétlés nélkül; középen megjelölt `X` |
| a középső sorban az 1., a 2. és a 4. mezőre kattintasz | a mezők sárgák; még nincs `BINGÓ!` |
| a középső sor 5. mezője | megjelenik: `BINGÓ!` |
| a középső mezőre kattintasz | nem változik |
| újra a középső sor 5. mezője | a jelölés és a `BINGÓ!` is eltűnik |
| *Mentés* | üzenet; a fájlban öt sor van, soronként négy pontosvesszővel |
| a fájlnév üres, *Mentés* | hibaüzenet |
| a fájlnév `nincs/ilyen.txt`, *Mentés* | hibaüzenet, a program tovább fut |
| *Új kártya*, majd a bal felső saroktól induló átló négy száma | `BINGÓ!` |

## Így néz ki

A program egy teljes sor megjelölése után:

### WinFormsban

![A Bingókártya ablaka, megjelölt középső sorral és BINGÓ! felirattal](images/bingo-card-sample.svg)

### WPF-ben

![A Bingókártya ablaka, megjelölt középső sorral és BINGÓ! felirattal](images/bingo-card-sample.svg)

### MAUI-ban

![A Bingókártya képernyője telefonon, megjelölt középső sorral és BINGÓ! felirattal](images/bingo-card-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- Készíts *Húzás* gombot, amely 1 és 75 között ismétlés nélkül számokat sorsol, és mutatja az utolsó ötöt.
- A program csak azt a számot engedje megjelölni, amelyet már kihúztak.
- Lehessen elmentett kártyát visszatölteni. Ellenőrizd is, hogy a fájlban szabályos kártya van-e.

## Forrás

A 2023. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_emelt/e_infoism_23okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A kártya szabályai az eredeti feladatból valók.
