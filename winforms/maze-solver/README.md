# Útkereső

**Haladó asztali feladat: szövegfájl beolvasása kétdimenziós tömbbe, útkereső algoritmus megírása leírás alapján, megjelenítés lépésenként, időzítővel.** Ajánlott idő: 90 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Hogyan talál ki egy robot a labirintusból? Nem látja felülről az egészet, csak azt, hogy a mellette lévő cella szabad-e. Készíts programot, amely betölt egy labirintust, és lépésről lépésre megmutatja, merre jár a robot, hol fordul vissza, és kijut-e a végén.

**Cél:** a program egyetlen ablakból áll. Kirajzolja a fájlból beolvasott labirintust, majd időzítővel, lépésenként lejátssza az útkeresést.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `MazeSolverGUI`.
- Egyetlen Form, `FrmMazeSolver` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `MazeSolverGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `openButton`, `stepsTextBlock`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## Az adatfájlok

Két labirintust kapsz: [`maze-1.txt`](maze-1.txt) és [`maze-2.txt`](maze-2.txt). Minden sor a labirintus egy sora, `X` jelöli a falat, szóköz az utat. A sorok egyforma hosszúak, a méret fájlonként eltérhet, de legfeljebb 20×20. Az első:

```plaintext
XXXXXXXXXXXX
           X
X      X   X
X      X   X
X  XX  X   X
X        XXX
X  X       X
X  X    X XX
X  X  XXXX X
X          X
X  XX       
XXXXXXXXXXXX
```

## Az útkeresés

A program cellánként halad, és mindig csak jobbra vagy lefelé lép tovább. Ha elakad, visszalép. A bejáratról indul (második sor, első oszlop), ezt a cellát rögtön az úthoz veszi. Utána minden lépésben az első igaz szabályt követi:

1. Ha a jobb oldali szomszéd szabad, átlép oda, és a cella az út része lesz.
2. Különben, ha az alsó szomszéd szabad, oda lép, és a cella az út része lesz.
3. Különben, ha éppen a bejáraton áll, nincs megoldás, a keresés véget ér.
4. Különben zsákutcába jutott: a celláját zsákutcának jelöli, és visszalép oda, ahonnan jött. Ha a bal oldali szomszéd az út része, akkor balra, különben felfelé.

A keresés akkor is véget ér, ha a kijáratra lépett (utolsó előtti sor, utolsó oszlop). Szabad az a cella, amely nem fal, nem az út része és nem zsákutca.

Mivel a program előre csak jobbra és lefelé léphet, nem minden labirintusból talál ki. Ez nem a te hibád.

## A felület vázlata

![Az Útkereső ablakának vázlata egy megnyitott labirintussal](images/maze-solver-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `FrmMazeSolver` | Form | Text: `Útkereső`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `btnOpen` | Button | Text: `Megnyitás` |
| `btnStart` | Button | Text: `Indítás`; Enabled: `False` |
| `lblSteps` | Label | Text: `Lépések: 0` |
| `pnlMaze` | Panel | AutoSize: `True`; üres, ebbe kerül a rács |
| `lblStatus` | Label | Text: `Nyiss meg egy labirintust!`; félkövér betűvel (Font → Bold: `True`) |
| `dlgOpen` | OpenFileDialog | Filter: `Szövegfájlok\|*.txt`; FileName: üres |
| `tmrStep` | Timer | Interval: `60` |

> **Új elem: Timer**
>
> - A **Timer** (*Toolbox → Components*) a megadott időközönként (`Interval`, ezredmásodpercben) kiváltja a `Tick` eseményt. A `Start()` elindítja, a `Stop()` leállítja.
> - Az útkeresést **ne ciklussal** írd meg. Amíg egy eseménykezelő fut, az ablak nem rajzolódik újra, ezért egy ciklusból csak a végeredmény látszana. Egy `Tick` egyetlen lépés legyen.
> - Az aktuális hely és a lépések száma ezért a Form osztály mezőiben legyen, hogy a következő `Tick` onnan folytassa.
>
> **A rács:** minden cella egy kódból létrehozott Label (`new Label()`), 20×20 képpontos, a színe a `BackColor`. Megadod a `Size` és a `Location` értékét, majd `pnlMaze.Controls.Add(cell)`. Új labirintus megnyitásakor a régi Labelekre hívd meg a `Dispose()` metódust.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Útkereső`; ResizeMode: `CanMinimize`; SizeToContent: `WidthAndHeight` |
| `openButton` | Button | Content: `Megnyitás` |
| `startButton` | Button | Content: `Indítás`; IsEnabled: `False` |
| `stepsTextBlock` | TextBlock | Text: `Lépések: 0` |
| `mazeGrid` | UniformGrid | üres, ebbe kerül a rács; HorizontalAlignment: `Left` |
| `statusTextBlock` | TextBlock | Text: `Nyiss meg egy labirintust!`; FontWeight: `Bold` |

A fájlmegnyitó ablakot kódból hozod létre (`OpenFileDialog`, a `Microsoft.Win32` névtérből), a szűrője `Szövegfájlok|*.txt`. A `ShowDialog()` `true` értéket ad, ha a felhasználó választott fájlt.

> **Új elem: DispatcherTimer**
>
> Az időzítő a megadott időközönként kiváltja a `Tick` eseményt. Kódból készül (`using System.Windows.Threading;`):
>
> ```csharp
> private readonly DispatcherTimer timer = new();
>
> // a konstruktorban
> timer.Interval = TimeSpan.FromMilliseconds(60);
> timer.Tick += Timer_Tick;
> ```
>
> - A `Start()` elindítja, a `Stop()` leállítja.
> - Az útkeresést **ne ciklussal** írd meg. Amíg egy eseménykezelő fut, az ablak nem rajzolódik újra, ezért egy ciklusból csak a végeredmény látszana. Egy `Tick` egyetlen lépés legyen.
> - Az aktuális hely és a lépések száma ezért az ablak osztályának mezőiben legyen, hogy a következő `Tick` onnan folytassa.
>
> **A rács:** a `UniformGrid` egyforma cellákra osztja a helyét. Add meg a `Rows` és a `Columns` értékét, a `Width` és a `Height` pedig cellánként 20 legyen. Minden cella egy kódból létrehozott `Border`, a színe a `Background`: `mazeGrid.Children.Add(cell);`. A cellák soronként, balról jobbra kerülnek a helyükre. Új labirintus megnyitásakor a régieket a `mazeGrid.Children.Clear();` veszi le.

## Segítség

- Két kétdimenziós tömböt használj: a `char[,]` a cellák állapotát tárolja (`X`: fal, szóköz: szabad, `O`: út, `-`: zsákutca), a másik a cellákat megjelenítő vezérlőket.
- Írj egy metódust, amely egy cella állapotát és színét egyszerre állítja be. Ha mindig ezt hívod, a kettő nem tér el egymástól.
- A külső fal miatt a szomszédok vizsgálatánál nem lépsz ki a tömbből, kivéve a bejáraton balra: ezért áll a 3. szabály a 4. előtt.

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Megnyitás* gombra a felhasználó válasszon ki egy `.txt` fájlt, a program pedig olvassa be a labirintust egy `char[,]` tömbbe. Ha nem választ fájlt, ne változzon semmi. |
| 2. | A program rajzolja ki a labirintust: a fal sötétszürke, a szabad cella fehér. Az állapot szövege `Indulhat a keresés.`, a lépések száma 0, az *Indítás* gomb aktív. |
| 3. | Az *Indítás* gombra az állapot `Keresés…` legyen, a gomb legyen inaktív, a bejárat zöld, és induljon el az időzítő. |
| 4. | Az időzítő minden jelzésére a program tegyen meg egy lépést a fenti szabályok szerint, és növelje a lépések számát. Az út cellái zöldek, a zsákutcák narancssárgák legyenek. |
| 5. | Ha a program a kijáratra lépett, álljon le az időzítő, és az állapot ez legyen: `Megvan az út!` |
| 6. | Ha nincs megoldás, álljon le az időzítő, és az állapot ez legyen: `Nincs megoldás.` |
| 7. | Új labirintust keresés közben is meg lehessen nyitni: ilyenkor a régi keresés álljon le, a régi rács tűnjön el, és minden a kezdő állapotból induljon. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–2. feladat 30 perc · 3–4. feladat 30 perc · 5–7. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | az *Indítás* gomb inaktív |
| *Megnyitás*, `maze-1.txt` | 12×12 cella, 1 bejárat balra fent, 1 kijárat jobbra lent; `Indulhat a keresés.` |
| *Indítás* | a zöld út lépésenként nő, az elakadásoknál narancssárgán visszahúzódik; a végén `Megvan az út!`, `Lépések: 76`, 21 zöld és 28 narancssárga cella |
| *Megnyitás*, `maze-2.txt`, *Indítás* | `Nincs megoldás.`, `Lépések: 57`; csak a bejárat zöld, 28 cella narancssárga |
| `maze-1.txt`, *Indítás*, és menet közben megnyitod a `maze-2.txt` fájlt | a keresés leáll, az új labirintus látszik, `Lépések: 0`, az *Indítás* aktív |

Az első labirintusnál a keresés végén a program így néz ki:

![Az Útkereső ablaka a megtalált úttal és a zsákutcákkal](images/maze-solver-sample.svg)

## Továbbfejlesztési lehetőségek

- A keresés sebességét egy csúszkával lehessen állítani.
- Legyen *Szünet* és *Egy lépés* gomb is.
- Bővítsd úgy az algoritmust, hogy balra és felfelé is elindulhasson. Vigyázz: ilyenkor a visszalépéshez meg kell jegyezned a megtett utat.

## Forrás

A 2023. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_emelt/e_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot csak a grafikus programra szűkítettük. A két labirintus az eredeti forráscsomagból való, az algoritmus az eredeti feladatlapé, saját szavakkal leírva.
