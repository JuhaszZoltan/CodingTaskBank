# Sudoku-ellenőrző

**Kezdő asztali feladat: szám léptetése két gombbal, szöveg hosszának kiírása gépelés közben, ellenőrzés üzenetablakkal.** Ajánlott idő: 45 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Egy rejtvényújság sudokuit számsorként tárolják: a tábla sorait egymás után írják, az üres mező helyén 0 áll. Egy 4 × 4-es táblából így 16, egy 9 × 9-esből 81 számjegy lesz. Ilyen hosszú sorban könnyű egy számot kihagyni. Készíts programot, amely megmondja, jó-e a begépelt számsor.

**Cél:** a program egyetlen ablakból áll. Két gombbal be lehet állítani a tábla méretét, a program gépelés közben mutatja a számsor hosszát, gombnyomásra pedig megmondja, mi a baj vele.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `SudokuCheckerGUI`.
- Egyetlen Form, `FrmSudokuChecker` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `SudokuCheckerGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `sizeTextBox`, `checkButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## A felület vázlata

![A Sudoku-ellenőrző ablakának vázlata a vezérlők helyével](images/sudoku-checker-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Új feladvány mérete:*, *Kezdőállapot:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmSudokuChecker` | Form | Text: `Sudoku-ellenőrző`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `btnMinus` | Button | Text: `−`; Enabled: `False` |
| `txtSize` | TextBox | Text: `4`; ReadOnly: `True`; TextAlign: `Center` |
| `btnPlus` | Button | Text: `+` |
| `txtPuzzle` | TextBox | Font: `Consolas` |
| `lblLength` | Label | Text: `Hossz: 0 / 16` |
| `btnCheck` | Button | Text: `Ellenőrzés` |

> **Új elem: TextChanged**
>
> A TextBox `TextChanged` eseménye minden leütés után lefut, törléskor és beillesztéskor is. Feliratkozás a konstruktorban: `txtPuzzle.TextChanged += TxtPuzzle_TextChanged;`

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Sudoku-ellenőrző`; ResizeMode: `CanMinimize` |
| `minusButton` | Button | Content: `−`; IsEnabled: `False` |
| `sizeTextBox` | TextBox | Text: `4`; IsReadOnly: `True`; TextAlignment: `Center` |
| `plusButton` | Button | Content: `+` |
| `puzzleTextBox` | TextBox | FontFamily: `Consolas` |
| `lengthTextBlock` | TextBlock | Text: `Hossz: 0 / 16` |
| `checkButton` | Button | Content: `Ellenőrzés` |

> **Új elem: TextChanged**
>
> A TextBox `TextChanged` eseménye minden leütés után lefut, törléskor is: `TextChanged="PuzzleTextBox_TextChanged"`. Ha a mezőnek a XAML-ben kezdőszöveget adsz, az esemény már az ablak felépülése közben is lefut, amikor a később következő vezérlők még nem léteznek. Ebben a feladatban a mező üresen indul, így ez nem okoz gondot.

## Segítség

A karaktereket össze lehet hasonlítani, mert a számjegyek sorban követik egymást a kódtáblában. Azt, hogy egy karakter 0 és a tábla mérete közötti számjegy-e, így döntheted el:

```csharp
bool isDigit = c >= '0' && c <= '0' + size;
```

## Feladatok

| # | feladat |
|---|---|
| 1. | A tábla méretét az ablak osztályának egyik mezője tárolja. Induláskor 4. |
| 2. | A *+* gomb eggyel növelje, a *−* gomb eggyel csökkentse a méretet, és az új érték jelenjen meg a két gomb között. Ide beírni ne lehessen. |
| 3. | A méret 4 és 9 között maradjon: 4-nél a *−*, 9-nél a *+* gomb legyen inaktív. |
| 4. | A számsor alatt mindig látszódjon, hány karakter van a mezőben, és hány kell: `Hossz: 14 / 16`. Ez gépelés közben és a méret változásakor is frissüljön. |
| 5. | Az *Ellenőrzés* gomb előbb a karaktereket nézze meg. Egy 4 × 4-es táblában csak 0 és 4 közötti számjegy lehet. Az első hibásnál üzenetablakban ez jelenjen meg: `Nem lehet benne ilyen karakter: 5`. |
| 6. | Ha a karakterek jók, de a számsor rövid, az üzenet mondja meg, mennyi hiányzik: `A feladvány rövid: kell még 2 számjegy!` |
| 7. | Ha hosszú: `A feladvány hosszú: törlendő 2 számjegy!` |
| 8. | Ha minden rendben: `A feladvány megfelelő hosszúságú!` |

**Időbeosztás (javaslat):** projekt és felület 10 perc · 1–3. feladat 15 perc · 4. feladat 5 perc · 5–8. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | a méret `4`; a *−* gomb inaktív; `Hossz: 0 / 16` |
| `00120103000040`, *Ellenőrzés* | `Hossz: 14 / 16`; az üzenet szerint még 2 számjegy kell |
| `0012010300004020`, *Ellenőrzés* | megfelelő hosszúságú |
| `001201030000402012`, *Ellenőrzés* | 2 számjegy törlendő |
| `0012010300005020`, *Ellenőrzés* | `Nem lehet benne ilyen karakter: 5` |
| *+* | a méret `5`; `Hossz: 16 / 25` |
| *+*, majd `034000000024005300400105601200000041`, *Ellenőrzés* | `Hossz: 36 / 36`; megfelelő hosszúságú |
| háromszor *+* | a méret `9`; a *+* gomb inaktív |

## Így néz ki

A program egy jó 6 × 6-os számsorral:

![A Sudoku-ellenőrző ablaka, egy 6 × 6-os feladvánnyal](images/sudoku-checker-sample.svg)

## Továbbfejlesztési lehetőségek

- Rajzold ki a táblát szövegként: minden sorba annyi számjegy kerüljön, amekkora a méret.
- A számsor hosszából a program maga is ki tudja találni a méretet. Oldd meg, hogy ne kelljen beállítani.
- Vizsgáld meg, van-e olyan sor a táblában, amelyben egy szám kétszer szerepel. A 0 nem számít.

## Forrás

A 2020. májusi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_kozep/k_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A 6 × 6-os feladvány az eredeti forráscsomagból való.
