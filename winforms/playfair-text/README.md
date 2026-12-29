# Playfair: a titkosítandó szöveg

**Középhaladó asztali feladat: szöveg folyamatos ellenőrzése több szabállyal, állapot jelzése színnel, a hibás rész kijelölése.** Ajánlott idő: 60 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

A Playfair-kód a 19. században született, és betűpárokat titkosít. A titkosítás előtt a szöveget elő kell készíteni: csak az angol ábécé nagybetűi maradhatnak benne, kettesével, szóközzel elválasztva, és egy páron belül nem állhat két egyforma betű. Készíts programot, amely gépelés közben figyeli, hogy a szöveg megfelel-e ezeknek a szabályoknak.

**Cél:** a program egyetlen ablakból áll. Minden változás után ellenőrzi a szöveget, a felirat színével és egy rövid üzenettel jelzi az állapotot, és gombnyomásra kijelöli a hibás betűpárt. Titkosítania nem kell.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `PlayfairTextGUI`.
- Egyetlen Form, `FrmPlayfairText` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).
- A szöveg vizsgálata külön osztályba kerüljön (például `PairChecker`), amely nem használ vezérlőt.

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `PlayfairTextGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `messageTextBox`, `jumpButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.
- A szöveg vizsgálata külön osztályba kerüljön (például `PairChecker`), amely nem használ vezérlőt.

## A felület vázlata

![A Playfair-szöveg ablakának vázlata a vezérlők helyével](images/playfair-text-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. Ebben az ablakban minden vezérlőre hivatkozik a kód.

| példanév | típus | beállítás |
|---|---|---|
| `FrmPlayfairText` | Form | Text: `Playfair-szöveg`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `lblCaption` | Label | Text: `Előkészített szöveg:`; Font: félkövér |
| `txtMessage` | TextBox | Text: `HI DE TH EG OL DI NT HE TR EX ES TU MP`; Multiline: `True`; HideSelection: `False` |
| `lblStatus` | Label | üres szöveg |
| `btnJump` | Button | Text: `Ugrás a hibára`; Enabled: `False` |

> **Új elem: szín kódból, kijelölés és TextChanged**
>
> - A felirat színét a `ForeColor` adja: `lblCaption.ForeColor = Color.Red;`
> - Szövegrész kijelölése: `txtMessage.Focus();`, majd `txtMessage.Select(kezdet, hossz);`. A `HideSelection: False` miatt a kijelölés akkor is látszik, ha a kurzor már máshol van.
> - A `TextChanged` esemény minden leütés után lefut. A kezdőszöveget viszont még a feliratkozás előtt kapja meg a mező, ezért az első ellenőrzést a konstruktorból indítsd el.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ebben az ablakban minden vezérlőre hivatkozik a kód.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Playfair-szöveg`; ResizeMode: `CanMinimize` |
| `captionTextBlock` | TextBlock | Text: `Előkészített szöveg:`; FontWeight: `Bold` |
| `messageTextBox` | TextBox | Text: `HI DE TH EG OL DI NT HE TR EX ES TU MP`; TextWrapping: `Wrap`; Height: `72` |
| `statusTextBlock` | TextBlock |  |
| `jumpButton` | Button | Content: `Ugrás a hibára` |

> **Új elem: szín kódból, kijelölés és IsInitialized**
>
> - A felirat színét a `Foreground` adja: `captionTextBlock.Foreground = Brushes.Red;`
> - Szövegrész kijelölése: `messageTextBox.Focus();`, majd `messageTextBox.Select(kezdet, hossz);`
> - A `TextChanged` esemény már az ablak felépülése közben is lefut, mert a mezőnek a XAML-ben van kezdőszövege. Ekkor az alatta lévő vezérlők még nem léteznek. A kezelő elején ezért nézd meg az `IsInitialized` tulajdonságot, és az első ellenőrzést a konstruktorból indítsd el.

## A szabályok

A szabályokat ebben a sorrendben vizsgáld, és csak az első hibát jelezd.

| a szöveg állapota | a felirat színe | üzenet |
|---|---|---|
| nem egy-egy szóközzel elválasztott, kétkarakteres részekből áll | piros | `Nem egy-egy szóközzel elválasztott betűpárokból áll.` |
| párokból áll, de van benne más, mint A és Z közötti nagybetű | kék | `Nem angol nagybetű: Kt (5. pár)` |
| csak nagybetűk vannak benne, de valamelyik pár két egyforma betű | bíborvörös (magenta) | `Azonos betűk: PP (7. pár)` |
| minden rendben | zöld | `Rendben, 13 betűpár.` |

## Segítség

A `text.Split(' ')` a szóközöknél darabolja fel a szöveget. Két egymás utáni szóköz között üres szöveg keletkezik, tehát a dupla szóközt nem kell külön keresned: az üres rész hossza sem 2.

Ha a szöveg szabályosan tagolt, akkor egy pár a szóközzel együtt három karakter. A 0-tól számolt `n`. pár ezért a `3 * n`. karakternél kezdődik.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts osztályt, amely megkapja a szöveget, és feldarabolja párokra. |
| 2. | Legyen egy metódusa, amely megmondja, hogy minden rész pontosan két karakterből áll-e. |
| 3. | Legyen egy metódusa, amely megadja az első olyan pár helyét, amelyben nem csak angol nagybetű van. Ha nincs ilyen, az eredmény -1. |
| 4. | Legyen egy metódusa, amely ugyanígy az első olyan párt keresi meg, amelyben két egyforma betű van. |
| 5. | A szöveg minden változásakor fusson le az ellenőrzés, és a felirat színe meg az üzenet a táblázat szerint változzon. Induláskor is a kezdőszöveg állapota látszódjon. |
| 6. | Az *Ugrás a hibára* gomb csak akkor legyen aktív, ha van megnevezhető hibás pár, vagyis kék vagy bíborvörös állapotban. |
| 7. | A gomb tegye a kurzort a szövegmezőbe, és jelölje ki a hibás párt. |

**Időbeosztás (javaslat):** projekt és felület 10 perc · 1–4. feladat 25 perc · 5. feladat 15 perc · 6–7. feladat 10 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | zöld felirat; `Rendben, 13 betűpár.`; a gomb inaktív |
| `MG KR HN SL Kt BP` | kék felirat; `Nem angol nagybetű: Kt (5. pár)` |
| *Ugrás a hibára* | a mezőben a `Kt` van kijelölve |
| `MG KR HN SL KT BP PP` | bíborvörös felirat; `Azonos betűk: PP (7. pár)` |
| törlöd az utolsó betűt: `MG KR HN SL KT BP P` | piros felirat; a gomb inaktív |
| `MG  KR` (két szóközzel) | piros felirat |
| üres mező | piros felirat |
| `MM kr` | kék felirat; `Nem angol nagybetű: kr (2. pár)`, mert ez a szabály előbb áll |
| `ÁR KI` | kék felirat; `Nem angol nagybetű: ÁR (1. pár)` |

## Így néz ki

A program az *Ugrás a hibára* gomb megnyomása után:

![A Playfair-szöveg ablaka, az azonos betűkből álló pár kijelölve](images/playfair-text-sample.svg)

## Továbbfejlesztési lehetőségek

- A titkosított szöveg gyanús, ha rövid. Jelezd, ha tíznél kevesebb pár van benne.
- Készíts gombot, amely egy tetszőleges mondatot előkészít: nagybetűssé alakítja, a betűkön kívül mindent kivesz, és párokra bontja. A két egyforma betű közé tegyen X-et.
- Titkosítsd is a szöveget. A Playfair-kód szabályait könnyen megtalálod az interneten.

## Forrás

A 2020. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020tavasz_emelt/e_infoism_20maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A kezdőszöveg az eredeti forráscsomagból való.
