# Betűfelismerő

**Vizsgaszintű asztali feladat: rajzolható rács, beolvasás saját osztályba nyolcsoros egységekből, minták összehasonlítása.** Ajánlott idő: 90 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Egy régi kijelző minden betűt 4 oszlopból és 7 sorból álló rácson rajzol ki: ahol 1 áll, ott világít a pont, ahol 0, ott nem. Készíts programot, amelyben a betűt az egérrel lehet megrajzolni, és a program megmondja, melyik betű az. Ha már felismeri, egy egész szót is megfejthet vele.

**Cél:** a program egyetlen ablakból áll. Beolvassa a betűbankot, kattintással rajzolható rácsot mutat, rajzolás közben folyamatosan kiírja a felismert betűt, és megfejti egy fájlban kapott szót.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `LetterReaderGUI`.
- Egyetlen Form, `FrmLetterReader` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- Egy betű adatait saját osztály tárolja (például `Letter`), a fájlt is ez olvassa be.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `LetterReaderGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `letterTextBlock`, `clearButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- Egy betű adatait saját osztály tárolja (például `Letter`), a fájlt is ez olvassa be.

## Az adatfájlok

A [`letter-bank.txt`](letter-bank.txt) tizenkét betű rajzát tartalmazza. Egy betű nyolc sor: az elsőben maga a betű áll, alatta a rajz hét sora, soronként négy számjeggyel. Az első két betű így kezdődik:

```text
A
0110
1001
1001
1001
1111
1001
1001
B
1110
```

A [`word.txt`](word.txt) ugyanilyen felépítésű, de a betűk helyén kérdőjel áll: ezeket kell megfejteni.

Mindkét fájl a projekt `data` mappájába kerüljön, és a program így hivatkozzon rájuk:

```csharp
private const string BankPath = @"..\..\..\data\letter-bank.txt";
```

(A program a `bin\Debug\net10.0-windows` mappából fut, onnan három szinttel feljebb van a projekt mappája.)

## A felület vázlata

![A Betűfelismerő ablakának vázlata a vezérlők helyével](images/letter-reader-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A 28 mezőt a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `FrmLetterReader` | Form | Text: `Betűfelismerő`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `pnlCells` | Panel | AutoSize: `True`; üres, ebbe kerülnek a mezők |
| `lblLetter` | Label | Text: `?`; Font: 54 pontos, félkövér; AutoSize: `False`; TextAlign: `MiddleCenter` |
| `btnClear` | Button | Text: `Törlés` |
| `cmbBank` | ComboBox | DropDownStyle: `DropDownList`; az elemeit a program tölti fel |
| `btnWord` | Button | Text: `Szó megfejtése` |
| `lblWord` | Label | üres szöveg; Font: `Consolas` |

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
> pnlCells.Controls.Add(cell);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = pnlCells.Controls.IndexOf((Button)sender!);`
> - Ha soronként, balról jobbra adod hozzá a mezőket, az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A mező színét a `BackColor` adja.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A 28 mezőt a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Betűfelismerő`; ResizeMode: `CanMinimize` |
| `cellsGrid` | UniformGrid | Rows: `7`; Columns: `4`; induláskor üres |
| `letterTextBlock` | TextBlock | Text: `?`; FontSize: `72` |
| `clearButton` | Button | Content: `Törlés` |
| `bankComboBox` | ComboBox | az elemeit a program tölti fel |
| `wordButton` | Button | Content: `Szó megfejtése` |
| `wordTextBlock` | TextBlock | üres szöveg; FontFamily: `Consolas` |

> **Új elem: vezérlők létrehozása futás közben**
>
> A `UniformGrid` egyforma cellákra osztja a helyet, és sorban, balról jobbra tölti fel őket. A mezőket kódból teszed bele:
>
> ```csharp
> Button button = new();
> button.Click += CellButton_Click;
> cellsGrid.Children.Add(button);
> ```
>
> - Mindegyik gomb ugyanazt a metódust hívja. Hogy melyikre kattintottak, azt a `sender` mondja meg: `int index = cellsGrid.Children.IndexOf((Button)sender);`
> - Az indexből a sor `index / oszlopok száma`, az oszlop `index % oszlopok száma`.
> - A régi mezőket a `cellsGrid.Children.Clear();` távolítja el.
> - A gyári gomb kék lesz, amikor fölötte áll az egér, és eltakarja a beállított háttérszínt. Ha ez zavar, a gomb `Template` tulajdonságával adhatsz neki saját, egyszerű kinézetet.

## Segítség

A rajz hét sorát fűzd össze egyetlen, 28 karakteres szöveggé. Így két rajz összehasonlítása egyetlen `==` művelet, és a rács `i`. mezőjéhez a szöveg `i`. karaktere tartozik.

A fájlt nyolcasával járd be: a ciklusváltozó mindig egy betű első sorára mutasson, a rajz sorai az utána következő hét helyen vannak.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts osztályt egy betű és a rajza tárolására. |
| 2. | Írj metódust, amely beolvas egy ilyen fájlt, és a betűk listáját adja vissza. Mindkét fájlhoz ezt használd. |
| 3. | Induláskor a program hozza létre a rács 28 üres mezőjét, olvassa be a betűbankot, és töltse fel a legördülő listát a betűkkel. |
| 4. | Egy mezőre kattintva a mező legyen sötét, újabb kattintásra ismét világos. |
| 5. | Minden kattintás után a program keresse meg a rajzot a betűbankban, és írja ki a betűt. Csak a teljes egyezés számít. Ha nincs ilyen rajz, `?` jelenjen meg. |
| 6. | A *Törlés* gomb tegyen minden mezőt világossá, és törölje a választást a legördülő listában. |
| 7. | Ha a felhasználó betűt választ a listából, jelenjen meg annak a rajza a rácsban. |
| 8. | A *Szó megfejtése* gomb olvassa be a `word.txt` fájlt, fejtse meg a betűket, és írja ki őket egymás után. A nem ismert rajz helyén `?` álljon. |

**Időbeosztás (javaslat):** projekt, adatfájlok és felület 20 perc · 1–3. feladat 30 perc · 4–6. feladat 25 perc · 7–8. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | 28 világos mező; a betű `?`; a listában 12 elem: A, B, C, D, E, F, G, H, I, R, T, S |
| a felső sor mind a négy mezője, a 2–6. sor első mezője, végül a 4. sor 2. és 3. mezője | a betű még `?` |
| a bal alsó sarok | `F` |
| az alsó sor 2. mezője | `?` |
| az alsó sor 3. és 4. mezője | `E` |
| *Szó megfejtése* | `ERET?SEGI` |
| *Törlés* | üres rács, `?` |
| a listában az `A` | megjelenik az A rajza, a felismert betű is `A` |
| a bal felső mező | `?` |

## Így néz ki

A program a megrajzolt betűvel és a megfejtett szóval:

![A Betűfelismerő ablaka, a megrajzolt E betűvel](images/letter-reader-sample.svg)

## Továbbfejlesztési lehetőségek

- A megfejtett szóban egy betű hiányzik, mert ez a rajza nincs a bankban. Készíts gombot, amellyel az éppen megrajzolt új betű felvehető a bankba.
- Ha nincs teljes egyezés, a program írja ki a leghasonlóbb betűt és azt, hány mezőben tér el.
- Lehessen az egeret lenyomva tartva rajzolni.

## Forrás

A 2022. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022tavasz_emelt/e_infoism_22maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A betűbank és a megfejtendő szó az eredeti forráscsomagból való, csak a fájlnevek változtak.
