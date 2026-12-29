# Életjáték

**Haladó asztali feladat: szimuláció kétdimenziós tömbbel, időzítő, állás mentése és betöltése fájlválasztó ablakkal.** Ajánlott idő: 120 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

John Conway angol matematikus 1970-ben talált ki egy játékot, amelyhez nem kell játékos. Egy négyzetrácson sejtek élnek, és minden körben néhány egyszerű szabály dönti el, melyik él tovább, melyik hal meg és hol születik új. Pár sejtből is meglepő alakzatok születnek: van, amelyik pulzál, és van, amelyik végigsétál a táblán.

**Cél:** a program egyetlen ablakból áll. A kezdőállást kattintással lehet megrajzolni, elmenteni és visszatölteni, a program pedig körönként vagy magától lépteti a sejteket.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `GameOfLifeGUI`.
- Egyetlen Form, `FrmGameOfLife` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- A tábla állapota és a szabályok külön osztályba kerüljenek (például `LifeBoard`), amely nem használ vezérlőt.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `GameOfLifeGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `rowsComboBox`, `stepButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- A tábla állapota és a szabályok külön osztályba kerüljenek (például `LifeBoard`), amely nem használ vezérlőt.

## A felület vázlata

![Az Életjáték ablakának vázlata a vezérlők helyével](images/game-of-life-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A tábla mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `FrmGameOfLife` | Form | Text: `Életjáték`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbRows`, `cmbColumns` | ComboBox | DropDownStyle: `DropDownList`; az elemeiket a program tölti fel |
| `btnNew` | Button | Text: `Üres tábla` |
| `btnSave`, `btnLoad` | Button | Text: `Mentés`, `Betöltés…` |
| `btnStep` | Button | Text: `Következő kör` |
| `btnStart` | Button | Text: `Indítás` |
| `lblStatus` | Label | üres szöveg |
| `pnlBoard` | Panel | AutoSize: `True`; üres, ebbe kerülnek a mezők |
| `tmrStep` | Timer | Interval: `500` |
| `dlgOpen` | OpenFileDialog | Filter: `Szövegfájl (*.txt)\|*.txt` |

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
> pnlBoard.Controls.Add(cell);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = pnlBoard.Controls.IndexOf((Button)sender!);`
> - Ha soronként, balról jobbra adod hozzá a mezőket, az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A mező színét a `BackColor` adja.
> - A régi mezőket ciklussal távolítsd el: amíg a `pnlBoard.Controls.Count` nagyobb nullánál, hívd meg a `pnlBoard.Controls[0].Dispose();` utasítást. Ez a Panelről is leveszi a gombot. A `Clear()` csak leveszi őket, de a memóriában maradnak.

> **Új elem: Timer és OpenFileDialog**
>
> Mindkettőt a Toolboxból húzod a Formra, de az ablakon nem látszanak: a tervező alján jelennek meg.
>
> - A `Timer` az `Interval` ezredmásodperc elteltével újra és újra kiváltja a `Tick` eseményt. Indítani a `Start()`, megállítani a `Stop()` metódussal lehet, az `Enabled` megmondja, hogy éppen jár-e.
> - A `dlgOpen.ShowDialog()` akkor ad `DialogResult.OK` értéket, ha a felhasználó választott fájlt. Az útvonal a `FileName` tulajdonságban van, a fájlt neked kell beolvasnod.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A tábla mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Életjáték`; SizeToContent: `WidthAndHeight`; ResizeMode: `CanMinimize` |
| `rowsComboBox`, `columnsComboBox` | ComboBox | az elemeiket a program tölti fel |
| `newButton` | Button | Content: `Üres tábla` |
| `saveButton`, `loadButton` | Button | Content: `Mentés`, `Betöltés…` |
| `stepButton` | Button | Content: `Következő kör` |
| `startButton` | Button | Content: `Indítás` |
| `statusTextBlock` | TextBlock | üres szöveg |
| `boardGrid` | UniformGrid | a sorok és az oszlopok számát, a méretét és a mezőit a program állítja be |

> **Új elem: vezérlők létrehozása futás közben**
>
> A `UniformGrid` egyforma cellákra osztja a helyet, és sorban, balról jobbra tölti fel őket. A mezőket kódból teszed bele:
>
> ```csharp
> Button button = new();
> button.Click += CellButton_Click;
> boardGrid.Children.Add(button);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = boardGrid.Children.IndexOf((Button)sender);`
> - Az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A régi mezőket a `boardGrid.Children.Clear();` távolítja el.
> - A gyári gomb kék lesz, amikor fölötte áll az egér, és eltakarja a beállított háttérszínt. Ha ez zavar, a gomb `Template` tulajdonságával adhatsz neki saját, egyszerű kinézetet.

> **Új elem: DispatcherTimer**
>
> Az időzítő kódból készül, és megadott időközönként lefuttat egy metódust. A fájl elejére kell a `using System.Windows.Threading;` sor.
>
> ```csharp
> private readonly DispatcherTimer timer = new();
>
> timer.Interval = TimeSpan.FromMilliseconds(500);   // a konstruktorban
> timer.Tick += Timer_Tick;
> ```
>
> Indítani a `Start()`, megállítani a `Stop()` metódussal lehet, az `IsEnabled` megmondja, hogy éppen jár-e. A fájlválasztóhoz (`OpenFileDialog`) a `using Microsoft.Win32;` sor kell.

## A szabályok

Egy mezőnek legfeljebb nyolc szomszédja van: vízszintesen, függőlegesen és átlósan. A tábla szélén kívül nincs élet.

| a mező most | élő szomszédok száma | a következő körben |
|---|---|---|
| élő | 2 vagy 3 | élő marad |
| élő | kevesebb vagy több | üres lesz |
| üres | pontosan 3 | új sejt születik |
| üres | más | üres marad |

A szabályok minden mezőre egyszerre érvényesek. Az új állást ezért másik tömbbe írd, és a szomszédokat mindig a régiben számold. Ha ugyanabban a tömbben módosítasz, a később sorra kerülő mezők már rossz szomszédokat látnak.

## Feladatok

| # | feladat |
|---|---|
| 1. | Töltsd fel a két legördülő listát az 5 és 20 közötti számokkal. Induláskor mindkettőben a 20 legyen kiválasztva, és egy üres, 20 × 20-as tábla látszódjon. |
| 2. | Az *Üres tábla* gomb hozzon létre új, üres táblát a választott mérettel. A régi mezők tűnjenek el. |
| 3. | Egy mezőre kattintva a mező élő (színes) legyen, újabb kattintásra ismét üres. |
| 4. | Mindig látszódjon a kör sorszáma és az élő sejtek száma: `0. kör, élő sejtek: 5`. |
| 5. | A *Mentés* gomb írja fájlba az állást: soronként egy sor, az élő mező `1`, az üres `0`, elválasztó nélkül. A fájl neve a méretből adódjon: 5 sor és 6 oszlop esetén `life-5x6.txt`. A mentésről üzenetablak tájékoztasson. |
| 6. | Írj metódust, amely megszámolja egy mező élő szomszédait. Figyelj a tábla széleire és a sarkokra. |
| 7. | A *Következő kör* gomb a szabályok szerint léptesse a táblát. |
| 8. | A *Betöltés…* gomb fájlválasztó ablakból nyisson meg egy elmentett állást. A tábla mérete a fájlból derüljön ki, a kör sorszáma induljon 0-ról. Hibás fájlnál a program ne álljon le, hanem adjon hibaüzenetet. |
| 9. | Az *Indítás* gombra a program fél másodpercenként magától lépjen. Közben a gomb felirata `Leállítás` legyen, és újra megnyomva álljon meg a léptetés. Új tábla és betöltés esetén is álljon meg. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–4. feladat 35 perc · 5–7. feladat 40 perc · 8–9. feladat 30 perc.

## Ellenőrizd

A sorokat és az oszlopokat 1-től számoljuk. A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | 400 üres mező; `0. kör, élő sejtek: 0` |
| 5 sor és 6 oszlop, *Üres tábla* | 30 mező |
| a 3. sorban a 2., a 3. és a 4. mező | vízszintes, három sejtes vonal; `0. kör, élő sejtek: 3` |
| *Mentés* | üzenet; a `life-5x6.txt` harmadik sora `011100`, a többi csupa 0 |
| *Következő kör* | a vonal függőleges lett a 3. oszlopban; `1. kör, élő sejtek: 3` |
| *Következő kör* még kétszer | `3. kör`; a vonal ismét függőleges |
| 12 × 12-es üres tábla; 1. sor 2., 2. sor 3., 3. sor 1., 2. és 3. mező, majd négyszer *Következő kör* | `4. kör, élő sejtek: 5`; ugyanez az alakzat eggyel lejjebb és eggyel jobbra |
| *Indítás*, pár másodperc múlva *Leállítás* | az alakzat továbbsétál, a kör sorszáma nő, majd megáll |
| *Betöltés…*, `life-5x6.txt` | 5 × 6-os tábla a vízszintes vonallal; `0. kör, élő sejtek: 3` |

A mentett fájl az elindított program mappájába kerül: `bin\Debug\net10.0-windows`.

## Így néz ki

A program a 12 × 12-es táblán, a negyedik kör után:

![Az Életjáték ablaka, a siklóval a negyedik kör után](images/game-of-life-sample.svg)

## Továbbfejlesztési lehetőségek

- Egy csúszkával lehessen állítani a léptetés sebességét.
- A program vegye észre, ha a tábla már nem változik, és ilyenkor álljon le magától.
- A tábla szélei érjenek össze: ami jobbra kimegy, bal oldalon jöjjön be.

## Forrás

A 2021. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021osz_emelt/e_infoism_21okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A tábla méretei és a mentés formája az eredeti feladatból valók.
