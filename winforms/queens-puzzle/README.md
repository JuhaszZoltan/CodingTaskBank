# Királynők a táblán

**Vizsgaszintű asztali feladat: változó méretű tábla létrehozása, kétdimenziós tömb, a sakk ütési szabályainak vizsgálata.** Ajánlott idő: 90 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Hogyan tehetsz nyolc királynőt a sakktáblára úgy, hogy egyik se üsse a másikat? A kérdést 1848-ban tették fel először, és a 8 × 8-as táblán 92 megoldása van. Készíts programot, amelyben ki lehet próbálni, akár más méretű, téglalap alakú táblán is. A szabálytalan lépést a program nem engedi.

**Cél:** a program egyetlen ablakból áll. A megadott méretben létrehozza a táblát, kattintásra királynőt tesz le vagy vesz fel, megakadályozza az ütésben álló elhelyezést, és felismeri a megoldást.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `QueensPuzzleGUI`.
- Egyetlen Form, `FrmQueensPuzzle` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- A tábla állapota és az ütések vizsgálata külön osztályba kerüljön (például `QueensBoard`), amely nem használ vezérlőt.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `QueensPuzzleGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `rowsComboBox`, `newButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- A tábla állapota és az ütések vizsgálata külön osztályba kerüljön (például `QueensBoard`), amely nem használ vezérlőt.

## A felület vázlata

![A Királynők a táblán ablakának vázlata a vezérlők helyével](images/queens-puzzle-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A tábla mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `FrmQueensPuzzle` | Form | Text: `Királynők a táblán`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbRows`, `cmbColumns` | ComboBox | DropDownStyle: `DropDownList`; az elemeiket a program tölti fel |
| `btnNew` | Button | Text: `Új tábla` |
| `lblMessage` | Label | Text: `Minden sorban helyezz el egy királynőt!`; Font: félkövér |
| `lblCount` | Label | üres szöveg |
| `pnlBoard` | Panel | AutoSize: `True`; üres, ebbe kerülnek a mezők |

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
> - A királynő jele a mező `Text` tulajdonságába kerül. Nagyobb betűmérettel jobban látszik: `cell.Font = new Font("Segoe UI Symbol", 16F);`
> - A régi mezőket ciklussal távolítsd el: amíg a `pnlBoard.Controls.Count` nagyobb nullánál, hívd meg a `pnlBoard.Controls[0].Dispose();` utasítást. Ez a Panelről is leveszi a gombot. A `Clear()` csak leveszi őket, de a memóriában maradnak.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A tábla mezőit a program hozza létre, azoknak nem kell név.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Királynők a táblán`; SizeToContent: `WidthAndHeight`; ResizeMode: `CanMinimize` |
| `rowsComboBox`, `columnsComboBox` | ComboBox | az elemeiket a program tölti fel |
| `newButton` | Button | Content: `Új tábla` |
| `messageTextBlock` | TextBlock | Text: `Minden sorban helyezz el egy királynőt!`; FontWeight: `Bold` |
| `countTextBlock` | TextBlock | üres szöveg |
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

## Az ütés szabálya

A királynő vízszintesen, függőlegesen és átlósan bármilyen messzire üt. Az (r, c) mezőn álló királynő akkor üti a (row, column) mezőt, ha

- ugyanabban a sorban vannak: `r == row`, vagy
- ugyanabban az oszlopban vannak: `c == column`, vagy
- ugyanazon az átlón vannak: függőlegesen és vízszintesen ugyanannyi mezőre vannak egymástól, tehát `Math.Abs(r - row) == Math.Abs(c - column)`.

A királynő jele a `♛` karakter, innen is kimásolhatod.

## Feladatok

| # | feladat |
|---|---|
| 1. | Töltsd fel a két legördülő listát a 3 és 10 közötti számokkal, ciklussal. Induláskor mindkettőben a 8 legyen kiválasztva. |
| 2. | Készíts osztályt a táblának. A királynők helyét kétdimenziós `bool` tömb tárolja. |
| 3. | Írj metódust, amely eldönti, hogy egy mezőt üti-e valamelyik királynő. |
| 4. | Induláskor és az *Új tábla* gombra a program hozza létre a választott méretű tábla mezőit, sakktáblaszerűen váltakozó színnel. A régi mezők tűnjenek el. |
| 5. | Ha a felhasználó üres mezőre kattint, és azt egyik királynő sem üti, kerüljön oda egy királynő. Ha királynőre kattint, az tűnjön el. |
| 6. | Ha a mező ütésben áll, ne változzon semmi, csak a felirat: `Ide nem kerülhet: ütésben állna!` A következő szabályos lépésnél a felirat álljon vissza. |
| 7. | Mindig látszódjon, hány királynő van fent, és hány kell: `Királynők: 5 / 8`. Annyi kell, ahány sora van a táblának. |
| 8. | Ha minden sorban van királynő, jelenjen meg: `Feladvány megoldva!` Ezután a táblára ne lehessen kattintani, amíg nem kezdődik új. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 30 perc · 4–5. feladat 25 perc · 6–8. feladat 20 perc.

## Ellenőrizd

A sorokat és az oszlopokat 1-től számoljuk. A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | 8 × 8-as tábla; `Királynők: 0 / 8` |
| 1. sor 4. oszlop | megjelenik a királynő; `Királynők: 1 / 8` |
| 1. sor 6. oszlop | nem kerül oda; `Ide nem kerülhet: ütésben állna!` |
| 8. sor 4. oszlop, majd 4. sor 1. oszlop | egyik sem lehet: az első függőlegesen, a második átlósan áll ütésben |
| 2. sor 7. oszlop | szabályos; a felirat visszaáll; `Királynők: 2 / 8` |
| újra 2. sor 7. oszlop | a királynő eltűnik; `Királynők: 1 / 8` |
| a 2. sortól a 8.-ig sorban ezek az oszlopok: 6, 8, 3, 1, 7, 5, 2 | `Királynők: 8 / 8`; `Feladvány megoldva!` |
| bármelyik királynőre kattintasz | nem változik semmi |
| 3 sor és 10 oszlop, *Új tábla* | 30 mező; `Királynők: 0 / 3` |
| 1. sor 1., 2. sor 6., 3. sor 10. oszlop | `Feladvány megoldva!` |

## Így néz ki

A program a megoldott 8 × 8-as táblával:

![A Királynők a táblán ablaka, egy megoldott 8 × 8-as táblával](images/queens-puzzle-sample.svg)

## Továbbfejlesztési lehetőségek

- Színezd át azokat a mezőket, amelyeket legalább egy királynő üt.
- Van olyan méret, amelynek nincs megoldása, például ha a táblának több sora van, mint oszlopa. Gondold végig, miért, és figyelmeztess rá a tábla létrehozásakor.
- Készíts *Megoldás* gombot: a program keressen egy lehetséges elhelyezést, visszalépéses kereséssel (backtracking).

## Forrás

A 2024. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024tavasz_emelt/e_infoism_24maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A tábla méretei és a szabályok az eredeti feladatból valók.
