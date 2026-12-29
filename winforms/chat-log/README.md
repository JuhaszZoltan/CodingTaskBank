# Csevegések

**Vizsgaszintű asztali feladat: dátum és idő beolvasása fájlból, két legördülő lista feltöltése ismétlődés nélkül, szűrés és időtartamok összegzése.** Ajánlott idő: 75 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

Egy e-sport-egyesület tagjai online találkozót tartottak, és a rendszer minden csevegésnek feljegyezte a kezdetét, a végét és a két résztvevőjét. A naplóban több mint ötszáz sor van, ezért szemmel nehéz kikeresni, ki kivel mennyit beszélt. Készíts programot, amely két kiválasztott tag csevegéseit kilistázza, és összeadja az idejüket.

**Cél:** a program egyetlen ablakból áll. Két legördülő listából lehet kiválasztani, ki kezdeményezett és kit hívott, a lista és az összesítés pedig minden választás után frissül.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `ChatLogGUI`.
- Egyetlen Form, `FrmChatLog` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `ChatLogGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `callerComboBox`, `chatsListBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## Az adatfájl

A [`chats.txt`](chats.txt) 550 csevegés adatait tartalmazza, nagyjából a kezdetük sorrendjében. UTF-8 kódolású, az első sora fejléc, az elválasztó pontosvessző. Így kezdődik:

```csv
Kezdet;Vég;Kezdeményező;Fogadó
21.09.27-15:00:37;21.09.27-15:04:19;Marci;Krisztián
21.09.27-15:01:33;21.09.27-15:02:46;Dénes;Andrea
21.09.27-15:01:38;21.09.27-15:05:59;Tibor;Marci
```

| oszlop | tartalom |
|---|---|
| `Kezdet`, `Vég` | a csevegés kezdete és vége, `éé.hh.nn-óó:pp:mm` alakban |
| `Kezdeményező` | aki a csevegést indította |
| `Fogadó` | a másik résztvevő |

A fájl a projekt `data` mappájába kerüljön. A program a projekt `data` mappájából olvasson, relatív útvonallal:

```csharp
private const string FilePath = @"..\..\..\data\chats.txt";
```

(A program a `bin\Debug\net10.0-windows` mappából fut, onnan három szinttel feljebb van a projekt mappája.)

## A felület vázlata

![A Csevegések ablakának vázlata a vezérlők helyével](images/chat-log-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Kezdeményező:*, *Fogadó:*, *Csevegések:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmChatLog` | Form | Text: `Csevegések`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbCaller`, `cmbPartner` | ComboBox | DropDownStyle: `DropDownList` |
| `lstChats` | ListBox |  |
| `lblTotal` | Label | félkövér betűvel (Font → Bold: `True`) |

> **Vigyázz: az esemény a feltöltés közben is lefut**
>
> A ComboBox `SelectedIndexChanged` eseménye akkor is lefut, ha a kiválasztott elemet a kód állítja be. Induláskor az első lista beállításakor a második még üres. Ezért erre az eseményre csak a két lista feltöltése után iratkozz fel, és az első listázást te magad indítsd el. A két ComboBox használhatja ugyanazt az eseménykezelőt.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Csevegések`; ResizeMode: `CanMinimize` |
| `callerComboBox`, `partnerComboBox` | ComboBox |  |
| `chatsListBox` | ListBox | Height: `180` |
| `totalTextBlock` | TextBlock | FontWeight: `Bold` |

> **Vigyázz: az esemény a feltöltés közben is lefut**
>
> A ComboBox `SelectionChanged` eseménye akkor is lefut, ha a kiválasztott elemet a kód állítja be. Induláskor az első lista beállításakor a másodikban még nincs választás, vagyis a `SelectedItem` értéke `null`. Az eseménykezelő ezért csak akkor listázzon, ha mindkét listában van kiválasztott elem:
>
> ```csharp
> if (callerComboBox.SelectedItem is string caller && partnerComboBox.SelectedItem is string partner)
> {
>     // itt a caller és a partner már biztosan egy-egy név
> }
> ```
>
> A két ComboBox használhatja ugyanazt az eseménykezelőt. A fájl olvasásához a `using System.IO;` sort neked kell beírnod.

## Segítség

- Adott alakú dátum beolvasása (`using System.Globalization;`):

```csharp
DateTime start = DateTime.ParseExact("21.09.27-15:00:37", "yy.MM.dd-HH:mm:ss", CultureInfo.InvariantCulture);
```

- Két `DateTime` különbsége `TimeSpan`. A `TimeSpan` értékeket össze is adhatod, a kezdőérték a `TimeSpan.Zero`.
- Kiírás szövegen belül: `{start:MM.dd. HH:mm:ss}`. Időtartamnál: `total.ToString(@"hh\:mm\:ss")`, itt a kettőspont elé fordított perjel kell.
- Ismétlődés nélküli lista: csak azt a nevet vedd fel, amelyik még nincs benne (`Contains`). Az ábécérendet a `Sort()` állítja be.

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts `Chat` osztályt egy csevegés adatainak tárolására. A konstruktora a fájl egy sorát kapja meg, és a két időpontot `DateTime` típusként tárolja. Az osztály a csevegés hosszát is tudja megadni. |
| 2. | Induláskor a program olvassa be a fájlt egy listába. |
| 3. | A *Kezdeményező* listába azok a nevek kerüljenek, akik indítottak csevegést, a *Fogadó* listába azok, akiket kerestek. Minden név egyszer szerepeljen, ábécérendben. A neveket a fájlból gyűjtsd ki, ne írd be a kódba. |
| 4. | Induláskor az első listában az első, a másodikban az utolsó név legyen kiválasztva. |
| 5. | A program listázza ki azokat a csevegéseket, amelyeket a kiválasztott kezdeményező a kiválasztott fogadóval folytatott: `1. 09.27. 21:13:30 – 09.27. 21:14:01`. A sorszám minden listázásnál 1-ről induljon. |
| 6. | Ha nincs ilyen csevegés, a listában egyetlen sor legyen: `Nem történt beszélgetés.` |
| 7. | A lista alatt jelenjen meg a darabszám és az összes idő: `7 csevegés, összesen 00:33:23`. |
| 8. | Ha bármelyik legördülő listában megváltozik a választás, a lista és az összesítés azonnal frissüljön. |

**Időbeosztás (javaslat):** projekt, adatfájl és felület 15 perc · 1–2. feladat 20 perc · 3–4. feladat 15 perc · 5–8. feladat 25 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | mindkét listában 19 név; kiválasztva `Andrea` és `Zsombor`; `Nem történt beszélgetés.`; `0 csevegés, összesen 00:00:00` |
| kinyitod az első listát | `Dénes`, `Erzsi`, `Gábor`, `Gizella`: az ékezetes nevek is a helyükön vannak |
| Kezdeményező: `Lili`, Fogadó: `Kata` | hét sor, az első `1. 09.27. 21:13:30 – 09.27. 21:14:01`; `7 csevegés, összesen 00:33:23` |
| Kezdeményező: `Kata`, Fogadó: `Lili` | egy sor: `1. 09.27. 20:17:35 – 09.27. 20:18:58`; `1 csevegés, összesen 00:01:23` |
| mindkettő `Kata` | `Nem történt beszélgetés.`; `0 csevegés, összesen 00:00:00` |
| Kezdeményező: `Marci` | `6 csevegés, összesen 00:37:59` |

Lili és Kata csevegéseinél a program így néz ki:

![A Csevegések ablaka hét kilistázott csevegéssel](images/chat-log-sample.svg)

## Továbbfejlesztési lehetőségek

- Egy jelölőnégyzettel lehessen kérni, hogy a fordított irányú csevegések is látszódjanak.
- Írd ki a kiválasztott pár leghosszabb csevegését.
- Írd ki, melyik két tag beszélt egymással a legtöbbet.

## Forrás

A 2022. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_emelt/e_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot csak a grafikus programra szűkítettük. Az adatok az eredeti forráscsomagból valók.
