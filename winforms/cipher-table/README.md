# Kódtábla-ellenőrző

**Vizsgaszintű asztali feladat: fájl kiválasztása párbeszédablakban, szövegfájl megjelenítése táblázatként, több szempontú ellenőrzés egymásba ágyazott ciklusokkal.** Ajánlott idő: 90 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Az első világháborúban a németek az ADFGVX-rejtjellel titkosították az üzeneteiket. A kulcsa egy 6×6-os tábla, amelyben az angol ábécé 26 kisbetűje és a tíz számjegy szerepel összekeverve, mindegyik pontosan egyszer. Ha a táblába hiba csúszik, az üzenetet nem lehet visszafejteni. Készíts programot, amely megnyit egy kódtáblát, és megmondja, mi a baj vele.

**Cél:** a program egyetlen ablakból áll. A felhasználó kiválaszt egy fájlt, a program megmutatja a táblát, és felsorolja az összes hibáját.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `CipherTableGUI`.
- Egyetlen Form, `FrmCipherTable` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `CipherTableGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `openButton`, `messagesListBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## Az adatfájlok

Négy kódtáblát kapsz: [`code-table-1.txt`](code-table-1.txt), [`code-table-2.txt`](code-table-2.txt), [`code-table-3.txt`](code-table-3.txt), [`code-table-4.txt`](code-table-4.txt). Az első hibátlan:

```plaintext
7le2ua
n4oiz9
fpbgjd
0hrqy6
cs1mvx
5t8kw3
```

A fájlokban nincs fejléc és elválasztó: minden sor a tábla egy sora, minden karakter egy cella. A hibás fájlokban több vagy kevesebb sor lehet, és a sorok hossza is eltérhet. A fájlokat bárhová teheted, a program futás közben kérdezi meg, melyiket nyissa meg.

## A felület vázlata

![A Kódtábla-ellenőrző ablakának vázlata a vezérlők helyével](images/cipher-table-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Kódtábla:*, *Az ellenőrzés eredménye:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmCipherTable` | Form | Text: `Kódtábla-ellenőrző`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `btnOpen` | Button | Text: `Megnyitás` |
| `lblFile` | Label | Text: `Nincs megnyitott fájl.` |
| `lblTable` | Label | üres szöveg; Font: `Consolas; 16pt` |
| `lstMessages` | ListBox |  |
| `dlgOpen` | OpenFileDialog | Filter: `Szövegfájlok\|*.txt`; FileName: üres |

> **Új elem: OpenFileDialog**
>
> - Az **OpenFileDialog** a Windows szokásos fájlmegnyitó ablaka. A designerben az ablak alatti sávba kerül, mert magán az ablakon nem látszik.
> - A `dlgOpen.ShowDialog()` megjeleníti, és `DialogResult.OK` értéket ad vissza, ha a felhasználó választott fájlt. Ha a *Mégse* gombot nyomta meg, ne csinálj semmit.
> - A kiválasztott fájl teljes útvonala a `FileName` tulajdonságban van.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Kódtábla-ellenőrző`; ResizeMode: `CanMinimize` |
| `openButton` | Button | Content: `Megnyitás` |
| `fileTextBlock` | TextBlock | Text: `Nincs megnyitott fájl.` |
| `tableTextBlock` | TextBlock | üres szöveg; FontFamily: `Consolas`; FontSize: `22` |
| `messagesListBox` | ListBox | Height: `200` |

> **Új elem: OpenFileDialog**
>
> Az **OpenFileDialog** a Windows szokásos fájlmegnyitó ablaka. WPF-ben kódból hozod létre, és a `Microsoft.Win32` névtérben van:
>
> ```csharp
> OpenFileDialog dialog = new();
> dialog.Filter = "Szövegfájlok|*.txt";
> if (dialog.ShowDialog() == true)
> {
>     // a kiválasztott fájl teljes útvonala: dialog.FileName
> }
> ```
>
> - A `ShowDialog()` `true` értéket ad, ha a felhasználó választott fájlt. Ha a *Mégse* gombot nyomta meg, ne csinálj semmit.
> - A fájl olvasásához a `using System.IO;` sort is neked kell beírnod.

## Segítség

- A teljes útvonalból a fájl nevét a `Path.GetFileName(path)` adja meg.
- A megengedett karaktereket egyetlen szövegben is tárolhatod. Ezen végigmehetsz `foreach` ciklussal, és azt is megkérdezheted, benne van-e egy karakter:

```csharp
private const string ValidLetters = "abcdefghijklmnopqrstuvwxyz0123456789";
```

- A sor vége a szövegben: `Environment.NewLine`.
- Minden ellenőrzés külön metódusba kerüljön, különben nehéz lesz átlátni a kódot.

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Megnyitás* gombra jelenjen meg a fájlmegnyitó ablak, és csak a `.txt` fájlokat kínálja fel. Ha a felhasználó nem választ fájlt, az ablakban ne változzon semmi. |
| 2. | A program olvassa be a kiválasztott fájl sorait, és írja ki a fájl nevét, az útvonala nélkül. |
| 3. | Jelenítse meg a táblát: soronként, a karakterek között szóközzel. |
| 4. | Ha a tábla nem hat sorból áll, vagy bármelyik sora nem hat karakter hosszú, az eredmények közé ez kerüljön: `Hibás méret: a tábla nem 6×6-os.` Ez legfeljebb egyszer szerepeljen. |
| 5. | Minden karakternél, amely nem angol kisbetű és nem számjegy, írja ki: `Nem megengedett karakter: Q`. |
| 6. | Az összes megengedett karaktert számolja meg a táblában, előbb a betűket ábécérendben, aztán a számjegyeket. Ha valamelyik nem szerepel, írja ki: `h: hiányzik`, ha többször szerepel, a darabszámát is: `a: 2 példány`. |
| 7. | Ha egyik ellenőrzés sem talált hibát, az eredmény ez legyen: `A kódtábla megfelelő.` |
| 8. | Új fájl megnyitásakor az előző tábla és az előző eredmények tűnjenek el. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 30 perc · 4–5. feladat 15 perc · 6. feladat 20 perc · 7–8. feladat 10 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| *Megnyitás*, `code-table-1.txt` | hat sor, az első `7 l e 2 u a`; `A kódtábla megfelelő.` |
| *Megnyitás*, `code-table-2.txt` | öt sor; 14 üzenet: a méret, a `Q` és a `#` karakter, `a: 2 példány`, és tíz hiányzó: `h`, `i`, `k`, `t`, `w`, `3`, `5`, `6`, `8`, `9` |
| *Megnyitás*, `code-table-3.txt` | `g: 2 példány`, `q: hiányzik` |
| *Megnyitás*, `code-table-4.txt` | `Hibás méret: a tábla nem 6×6-os.`, `d: hiányzik`, `m: hiányzik`, `n: 2 példány` |
| *Megnyitás*, majd *Mégse* | semmi nem változik |
| *Megnyitás*, újra `code-table-1.txt` | csak ennyi: `A kódtábla megfelelő.` |

A második fájl megnyitása után a program így néz ki (a hosszú listát görgetni lehet):

![A Kódtábla-ellenőrző ablaka egy hibás tábla hibáival](images/cipher-table-sample.svg)

## Továbbfejlesztési lehetőségek

- A rejtjelben minden karaktert két betű jelöl: a sora és az oszlopa az `ADFGVX` betűi közül (az első sor első eleme `AA`, a második eleme `AD`). Ha a tábla hibátlan, írd ki egy beírt szó kódját.
- Legyen *Véletlen tábla* gomb, amely összekever egy hibátlan táblát.
- Ha a tábla üres, külön üzenet jelenjen meg.

## Forrás

A 2020. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_emelt/e_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot csak a grafikus programra szűkítettük. A kódtáblák az eredeti forráscsomagból valók.
