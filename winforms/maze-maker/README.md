# Labirintuskészítő

**Haladó asztali feladat: vezérlők létrehozása futás közben, kétdimenziós tömb, mentés szövegfájlba párbeszédablakkal és hibakezeléssel.** Ajánlott idő: 90 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Egy labirintusos játékhoz pályák kellenek. Szövegszerkesztőben pályát rajzolni kényelmetlen, mert könnyű elcsúszni egy karakterrel. Készíts programot, amelyben jelölőnégyzetekből álló rácson lehet kipipálni a falakat, és amely a kész pályát szövegfájlba menti.

**Cél:** a program egyetlen ablakból áll. A megadott méretben létrehoz egy rácsot, a külső falat magától kitölti, a belsejét a felhasználó rajzolja meg, a végén pedig fájlba menti.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `MazeMakerGUI`.
- Egyetlen Form, `FrmMazeMaker` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `MazeMakerGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `rowsComboBox`, `saveButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## A fájl formátuma

A labirintus minden sora a fájl egy sora, `X` jelöli a falat, szóköz az utat. A bejárat mindig a második sor első, a kijárat az utolsó előtti sor utolsó helye. Egy 7 sorból és 8 oszlopból álló labirintus:

```plaintext
XXXXXXXX
    XXXX
X X    X
X X XX X
X      X
XXXX    
XXXXXXXX
```

## A felület vázlata

![A Labirintuskészítő ablakának vázlata 12×12-es ráccsal, a bejárat és a kijárat helyével](images/maze-maker-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Sorok:*, *Oszlopok:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmMazeMaker` | Form | Text: `Labirintuskészítő`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `nudRows`, `nudColumns` | NumericUpDown | Minimum: `5`; Maximum: `20`; Value: `12` |
| `btnCreate` | Button | Text: `Létrehozás` |
| `btnSave` | Button | Text: `Mentés`; Enabled: `False` |
| `pnlMaze` | Panel | AutoSize: `True`; üres, ebbe kerül a rács |
| `dlgSave` | SaveFileDialog | Filter: `Szövegfájlok\|*.txt`; FileName: `maze-3.txt` |

> **Új elem: vezérlő létrehozása kódból**
>
> A 12×12-es rácshoz 144 CheckBox kell, ezt nem a designerben rakjuk össze. Ugyanolyan objektumok, mint a többi, csak a hozzáadásuk a te dolgod:
>
> ```csharp
> CheckBox cell = new();
> cell.Size = new Size(20, 20);
> cell.Location = new Point(40, 60);   // a Panel bal felső sarkától számolva
> pnlMaze.Controls.Add(cell);
> ```
>
> - A cella helye a sorából és az oszlopából számolható: vízszintesen `column * 20`, függőlegesen `row * 20`.
> - A létrehozott vezérlőket tedd el egy kétdimenziós tömbbe (`CheckBox[,]`), különben a mentésnél nem éred el őket.
> - Eltávolításkor mindegyikre hívd meg a `Dispose()` metódust: ez a Panelről is leveszi. A `pnlMaze.Controls.Clear()` csak leveszi őket, de a memóriában maradnak.
>
> **Új elem: SaveFileDialog.** A Windows szokásos fájlmentő ablaka. A `dlgSave.ShowDialog()` akkor ad `DialogResult.OK` értéket, ha a felhasználó megadta a fájl nevét. Az útvonal a `FileName` tulajdonságban van, a fájlt neked kell megírnod.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni. A WPF-ben nincs gyári számléptető vezérlő (olyan, amilyet a vázlat nyilakkal mutat), ezért a két méretet legördülő listából lehet kiválasztani.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Labirintuskészítő`; ResizeMode: `CanMinimize`; SizeToContent: `WidthAndHeight` |
| `rowsComboBox`, `columnsComboBox` | ComboBox | elemei 5 és 20 között, kódból feltöltve; induláskor 12 |
| `createButton` | Button | Content: `Létrehozás` |
| `saveButton` | Button | Content: `Mentés`; IsEnabled: `False` |
| `mazeGrid` | UniformGrid | üres, ebbe kerül a rács; HorizontalAlignment: `Left` |

> **Új elem: vezérlő létrehozása kódból**
>
> A 12×12-es rácshoz 144 CheckBox kell, ezeket nem a XAML-be írjuk. A `UniformGrid` egyforma cellákra osztja a helyét, ezért a cellák helyét nem kell kiszámolnod:
>
> ```csharp
> mazeGrid.Rows = 12;
> mazeGrid.Columns = 12;
> mazeGrid.Width = 12 * 20;
> mazeGrid.Height = 12 * 20;
>
> CheckBox cell = new();
> mazeGrid.Children.Add(cell);
> ```
>
> - A cellák sorban, balról jobbra kerülnek a rácsba, ezért külső ciklussal a sorokon, belsővel az oszlopokon menj végig.
> - A létrehozott vezérlőket tedd el egy kétdimenziós tömbbe (`CheckBox[,]`), különben a mentésnél körülményes elérni őket.
> - A régi cellákat a `mazeGrid.Children.Clear();` távolítja el.
> - Az `IsChecked` értéke `bool?`, ezért így vizsgáld: `cell.IsChecked == true`.
>
> **Új elem: SaveFileDialog.** A Windows szokásos fájlmentő ablaka, a `Microsoft.Win32` névtérben. Kódból hozod létre (`SaveFileDialog dialog = new();`), a javasolt nevet a `FileName`, a fájltípust a `Filter = "Szövegfájlok|*.txt"` adja meg. A `dialog.ShowDialog()` akkor ad `true` értéket, ha a felhasználó megadta a fájl nevét. A fájlt neked kell megírnod, ehhez a `using System.IO;` sor is kell.

## Segítség

- A tömb méretét a `cells.GetLength(0)` (sorok) és a `cells.GetLength(1)` (oszlopok) adja meg.
- Mielőtt kódolsz, írd fel, melyik cella tartozik a külső falhoz, melyik a bejárat, és melyik a kijárat, a sor és az oszlop indexével (0-tól számolva).

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Létrehozás* gombra a program készítsen a megadott méretnek megfelelő rácsot jelölőnégyzetekből, felirat nélkül. |
| 2. | A külső fal jelölőnégyzetei legyenek bejelölve és letiltva. |
| 3. | A bejárat és a kijárat jelölőnégyzete is legyen letiltva, de ne legyen bejelölve. |
| 4. | Ha már van rács az ablakban, a *Létrehozás* előbb távolítsa el a régit. |
| 5. | A *Mentés* gomb addig legyen inaktív, amíg nincs rács. |
| 6. | A *Mentés* gombra jelenjen meg a fájlmentő ablak. Ha a felhasználó megadta a fájlt, a program írja bele a labirintust a fenti formátumban. Ha a *Mégse* gombot nyomta meg, ne történjen semmi. |
| 7. | Sikeres mentés után jelenjen meg egy üzenet: `A labirintus mentése sikerült.` |
| 8. | Ha a mentés nem sikerül, a program ne álljon le, hanem írja ki a hiba szövegét egy hibaüzenetben (`MessageBox`, hiba ikonnal). |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 35 perc · 4–5. feladat 10 perc · 6–8. feladat 30 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | nincs rács; a *Mentés* inaktív |
| *Létrehozás* 12 sorral és 12 oszloppal | 144 jelölőnégyzet, ebből 42 bejelölt fal; a *Mentés* aktív |
| rákattintasz egy külső falra, a bejáratra, a kijáratra | nem változnak |
| 7 sor, 8 oszlop, *Létrehozás* | 56 jelölőnégyzet, 24 bejelölve; a régi rácsból nem maradt semmi |
| kirajzolod a fenti mintát, a sorok számát átírod 20-ra, *Mentés* | üzenet a sikerről; a fájl hét sora egyezik a mintával, mert a rács mérete számít, nem a beírt szám |
| *Mentés*, majd *Mégse* | semmi nem történik |
| 20 sor, 20 oszlop, *Létrehozás* | 400 jelölőnégyzet, 74 bejelölve, mind látszik az ablakban |

A minta labirintusa a programban így néz ki:

![A Labirintuskészítő ablaka egy 7×8-as labirintussal](images/maze-maker-sample.svg)

## Továbbfejlesztési lehetőségek

- Legyen *Megnyitás* gomb is, amely egy elmentett labirintust betölt szerkesztésre.
- A falakat lehessen lenyomott egérgombbal, húzással is kijelölni.
- Jelenjen meg, hány szabad cella van a labirintusban, és ez minden kattintás után frissüljön.

## Forrás

A 2023. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023tavasz_emelt/e_infoism_23maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot csak a grafikus programra szűkítettük. A 7×8-as minta az eredeti feladatlapból való.
