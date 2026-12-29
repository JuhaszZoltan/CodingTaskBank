# Keresztrejtvény-készítő

**Haladó asztali feladat: rács szerkesztése kattintással, szókezdetek keresése kétdimenziós tömbben, automatikus sorszámozás.** Ajánlott idő: 120 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

A keresztrejtvény készítője először a rácsot tervezi meg: eldönti, hová kerüljön fekete mező. A sorszámokat ezután kézzel írja be, és ha egyetlen fekete mezőt áthelyez, kezdheti elölről. Készíts szerkesztőt, amely minden kattintás után magától újraszámozza a rácsot.

**Cél:** a program egyetlen ablakból áll. A rácsot kattintással lehet szerkeszteni, a sorszámok és a szavak adatai azonnal frissülnek, a kész rácsot pedig el lehet menteni és vissza lehet tölteni.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `CrosswordMakerGUI`.
- Egyetlen Form, `FrmCrosswordMaker` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- A rács és a szavak vizsgálata külön osztályba kerüljön (például `Crossword`), amely nem használ vezérlőt.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `CrosswordMakerGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `rowsComboBox`, `saveButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- A rács és a szavak vizsgálata külön osztályba kerüljön (például `Crossword`), amely nem használ vezérlőt.

## Az adatfájlok

A program ilyen szövegfájlokat ment és tölt be: soronként egy sor, a fekete mező jele `#`, az üresé `-`. Kipróbáláshoz két kész rácsot kapsz: [`crossword-1.txt`](crossword-1.txt) (9 × 9) és [`crossword-2.txt`](crossword-2.txt) (8 × 11). Az első így kezdődik:

```text
----#----
---#----#
--#--#-#-
```

A két fájlt bárhová mentheted, a programban fájlválasztó ablakból lehet megnyitni őket.

## A felület vázlata

![A Keresztrejtvény-készítő ablakának vázlata a vezérlők helyével](images/crossword-maker-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A rács mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `FrmCrosswordMaker` | Form | Text: `Keresztrejtvény-készítő`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbRows`, `cmbColumns` | ComboBox | DropDownStyle: `DropDownList`; az elemeiket a program tölti fel |
| `btnNew` | Button | Text: `Üres rács` |
| `btnLoad`, `btnSave` | Button | Text: `Betöltés…`, `Mentés…` |
| `pnlGrid` | Panel | AutoSize: `True`; üres, ebbe kerülnek a mezők |
| `lblAcross`, `lblDown` | Label | üres szöveg |
| `lblWarning` | Label | üres szöveg; ForeColor: `Firebrick` |
| `dlgOpen` | OpenFileDialog | Filter: `Szövegfájl (*.txt)\|*.txt` |
| `dlgSave` | SaveFileDialog | Filter: `Szövegfájl (*.txt)\|*.txt`; FileName: `crossword-3.txt` |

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
> pnlGrid.Controls.Add(cell);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = pnlGrid.Controls.IndexOf((Button)sender!);`
> - Ha soronként, balról jobbra adod hozzá a mezőket, az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A mező színét a `BackColor` adja.
> - A sorszámok kis mezőben csak kis betűvel férnek el: `cell.Font = new Font("Segoe UI", 7F);`
> - A régi mezőket ciklussal távolítsd el: amíg a `pnlGrid.Controls.Count` nagyobb nullánál, hívd meg a `pnlGrid.Controls[0].Dispose();` utasítást. Ez a Panelről is leveszi a gombot. A `Clear()` csak leveszi őket, de a memóriában maradnak.

> **Új elem: fájlválasztó ablak**
>
> Az `OpenFileDialog` és a `SaveFileDialog` a Toolboxból kerül a Formra, az ablakon nem látszanak.
>
> ```csharp
> if (dlgOpen.ShowDialog() == DialogResult.OK)
> {
>     string[] lines = File.ReadAllLines(dlgOpen.FileName);
> }
> ```

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A rács mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Keresztrejtvény-készítő`; SizeToContent: `WidthAndHeight`; ResizeMode: `CanMinimize` |
| `rowsComboBox`, `columnsComboBox` | ComboBox | az elemeiket a program tölti fel |
| `newButton` | Button | Content: `Üres rács` |
| `loadButton`, `saveButton` | Button | Content: `Betöltés…`, `Mentés…` |
| `crosswordGrid` | UniformGrid | a sorok és az oszlopok számát, a méretét és a mezőit a program állítja be |
| `acrossTextBlock`, `downTextBlock` | TextBlock | üres szöveg |
| `warningTextBlock` | TextBlock | üres szöveg; Foreground: `Firebrick` |

> **Új elem: vezérlők létrehozása futás közben**
>
> A `UniformGrid` egyforma cellákra osztja a helyet, és sorban, balról jobbra tölti fel őket. A mezőket kódból teszed bele:
>
> ```csharp
> Button button = new();
> button.Click += CellButton_Click;
> crosswordGrid.Children.Add(button);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = crosswordGrid.Children.IndexOf((Button)sender);`
> - Az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A régi mezőket a `crosswordGrid.Children.Clear();` távolítja el.
> - A gyári gomb kék lesz, amikor fölötte áll az egér, és eltakarja a beállított háttérszínt. Ha ez zavar, a gomb `Template` tulajdonságával adhatsz neki saját, egyszerű kinézetet.

> **Új elem: fájlválasztó ablak**
>
> Az `OpenFileDialog` és a `SaveFileDialog` a `Microsoft.Win32` névtérben van.
>
> ```csharp
> OpenFileDialog dialog = new();
> dialog.Filter = "Szövegfájl (*.txt)|*.txt";
> if (dialog.ShowDialog() == true)
> {
>     Load(dialog.FileName);
> }
> ```

## Mi számít szónak?

- Szó az, ahol vízszintesen vagy függőlegesen **legalább két** üres mező áll egymás mellett.
- Vízszintes szó ott kezdődik, ahol a mező üres, tőle balra fekete mező vagy a rács széle van, tőle jobbra viszont üres mező. A függőleges ugyanígy, fentről lefelé.
- Az a mező kap sorszámot, ahol legalább egy szó kezdődik. A számozás balról jobbra, soronként halad, 1-től. Ha egy mezőben vízszintes és függőleges szó is kezdődik, közös sorszámuk van.
- **Magányos mező** az, amelyik üres, de egyik irányban sem része szónak.

Sokat egyszerűsít, ha írsz egy metódust, amely a rácson kívüli helyekre is választ ad: ami kívül van, az feketének számít. Így a széleket nem kell külön vizsgálnod.

## Feladatok

| # | feladat |
|---|---|
| 1. | Töltsd fel a két legördülő listát a 6 és 15 közötti számokkal. Induláskor mindkettőben a 15 legyen kiválasztva, és egy üres, 15 × 15-ös rács látszódjon. |
| 2. | Az *Üres rács* gomb hozzon létre új rácsot a választott mérettel. A régi mezők tűnjenek el. |
| 3. | Egy mezőre kattintva a mező legyen fekete, újabb kattintásra ismét üres. |
| 4. | Írj metódust, amely eldönti, kezdődik-e egy mezőben vízszintes szó, és egy másikat a függőlegeshez. |
| 5. | Számozd meg a szókezdeteket, és a sorszámok jelenjenek meg a mezőkben. Minden kattintás után az egész rács számozása frissüljön. |
| 6. | A rács alatt látszódjon, hány vízszintes és hány függőleges szó van, és milyen hosszú a leghosszabb: `Vízszintes: 18 szó, a leghosszabb 4 betűs`. |
| 7. | Ha van magányos mező, piros betűvel jelenjen meg a számuk: `Magányos mezők: 1`. Ha nincs, a felirat legyen üres. |
| 8. | A *Mentés…* gomb fájlválasztó ablakban kérje be a fájl nevét, és mentse el a rácsot. A sikerről vagy a hibáról üzenetablak tájékoztasson. |
| 9. | A *Betöltés…* gomb nyisson meg egy elmentett rácsot. A mérete a fájlból derüljön ki. Hibás fájlnál a program ne álljon le, hanem adjon hibaüzenetet. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 30 perc · 4–5. feladat 35 perc · 6–7. feladat 20 perc · 8–9. feladat 20 perc.

## Ellenőrizd

A sorokat és az oszlopokat 1-től számoljuk. A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | 225 mező; `Vízszintes: 15 szó, a leghosszabb 15 betűs`; a másik irányban ugyanennyi |
| *Betöltés…*, `crossword-1.txt` | 9 × 9-es rács; a legnagyobb sorszám 29; `Vízszintes: 18 szó, a leghosszabb 4 betűs`; `Függőleges: 20 szó, a leghosszabb 7 betűs` |
| 1. sor 1. oszlop | fekete lesz; mellette az 1. sor 2. mezője az új `1`; a legnagyobb sorszám 28 |
| újra 1. sor 1. oszlop | visszaáll az eredeti számozás |
| *Betöltés…*, `crossword-2.txt` | 8 × 11-es rács; a legnagyobb sorszám 21; `Vízszintes: 12 szó, a leghosszabb 10 betűs`; `Függőleges: 11 szó, a leghosszabb 8 betűs` |
| 6 × 6, *Üres rács* | mindkét irányban 6 szó, a leghosszabb 6 betűs; a legnagyobb sorszám 11 |
| 1. sor 2. oszlop, majd 2. sor 1. oszlop | `Magányos mezők: 1`; a bal felső mezőben nincs sorszám; a legnagyobb sorszám 9 |
| *Mentés…* | üzenet; a fájl első két sora `-#----` és `#-----` |

## Így néz ki

A program a betöltött `crossword-1.txt` fájllal:

![A Keresztrejtvény-készítő ablaka, a megszámozott 9 × 9-es ráccsal](images/crossword-maker-sample.svg)

## Továbbfejlesztési lehetőségek

- A fekete mezők a legtöbb újságban szimmetrikusan állnak. Legyen egy jelölőnégyzet: ha be van jelölve, a szemközti mező is változzon.
- Lehessen betűket is beírni a rácsba, és a program ezeket is mentse el.
- Listázd ki a szavakat a sorszámukkal és a hosszukkal, hogy a meghatározásokat mellé lehessen írni.

## Forrás

A 2024. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_emelt/e_infoism_24okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A két kész rács az eredeti forráscsomagból való, csak a fájlnevek változtak.
