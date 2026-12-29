# DNS-ellenőrző

**Középhaladó feladat: szöveg ellenőrzése gépelés közben, gomb engedélyezése és tiltása, betűk megszámolása ciklussal.** Ajánlott idő: 60 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

A DNS-t négy betűvel írjuk le: A, C, G és T. Egy laborban a rövid, 12 betűs szeleteket kézzel gépelik be, és könnyű egy betűt kihagyni vagy mellényúlni. Készíts programot, amely már gépelés közben jelzi a hibát, és csak a szabályos szeletet engedi felvenni.

**Cél:** a program egyetlen ablakból áll. Minden leütés után ellenőrzi a beírt szöveget, a jó szeleteket listába gyűjti, és mindegyikhez kiszámolja a G és C betűk arányát.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `DnaCheckerGUI`.
- Egyetlen Form, `FrmDnaChecker` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `DnaCheckerGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `addButton`, `lengthCheckBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `DnaCheckerGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `addButton`, `lengthCheckBox`.
- Az elrendezést `Grid` adja. A lista a `Grid` csillagos (`*`) sorába kerüljön: ott megkapja a maradék helyet, és görgethető lesz.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnAddClicked"`.

## A felület vázlata

### WinFormsban

![A DNS-ellenőrző ablakának vázlata a vezérlők helyével](images/dna-checker-sketch.svg)

### WPF-ben

![A DNS-ellenőrző ablakának vázlata a vezérlők helyével](images/dna-checker-sketch.svg)

### MAUI-ban

![A DNS-ellenőrző telefonos képernyőjének vázlata a vezérlők helyével](images/dna-checker-sketch.maui.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*DNS-szelet:*, *Felvett szeletek:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmDnaChecker` | Form | Text: `DNS-ellenőrző`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtSequence` | TextBox | CharacterCasing: `Upper` |
| `btnAdd` | Button | Text: `Felvétel`; Enabled: `False` |
| `chkLength` | CheckBox | Text: `A hossz nem 12 betű (0)`; Checked: `True`; AutoCheck: `False` |
| `chkLetters` | CheckBox | Text: `Hibás betű van benne ()`; AutoCheck: `False` |
| `lstSamples` | ListBox |  |
| `lblCount` | Label | Text: `Szeletek száma: 0` |

> **Új elem: TextChanged és AutoCheck**
>
> - A TextBox `TextChanged` eseménye minden változáskor lefut: gépeléskor, törléskor és akkor is, ha a `Text` értékét a kód állítja be.
> - Ha egy CheckBox `AutoCheck` tulajdonsága `False`, kattintásra nem változik, csak a kód állíthatja a `Checked` értékét. Így visszajelzésre használható.
> - A `CharacterCasing = Upper` beállítás a beírt kisbetűket nagybetűvé alakítja, ezzel a kódban nem kell foglalkoznod.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `DNS-ellenőrző`; ResizeMode: `CanMinimize` |
| `sequenceTextBox` | TextBox | CharacterCasing: `Upper` |
| `addButton` | Button | Content: `Felvétel`; IsEnabled: `False` |
| `lengthCheckBox` | CheckBox | Content: `A hossz nem 12 betű (0)`; IsChecked: `True`; IsHitTestVisible: `False`; Focusable: `False` |
| `lettersCheckBox` | CheckBox | Content: `Hibás betű van benne ()`; IsHitTestVisible: `False`; Focusable: `False` |
| `samplesListBox` | ListBox | Height: `110` |
| `countTextBlock` | TextBlock | Text: `Szeletek száma: 0` |

> **Új elem: TextChanged és a nem kattintható CheckBox**
>
> - A TextBox `TextChanged` eseménye minden változáskor lefut: gépeléskor, törléskor és akkor is, ha a `Text` értékét a kód állítja be.
> - Az `IsHitTestVisible="False"` beállítású vezérlő nem veszi észre az egeret, a `Focusable="False"` miatt pedig a Tab billentyű is átugorja. Az ilyen CheckBoxot csak a kód állíthatja (`IsChecked`), így visszajelzésre használható.
> - A `CharacterCasing="Upper"` beállítás a begépelt kisbetűket nagybetűvé alakítja, ezzel a kódban nem kell foglalkoznod.

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `DNS-ellenőrző` |
| `sequenceEntry` | Entry | IsSpellCheckEnabled: `False`; IsTextPredictionEnabled: `False` |
| `lengthCheckBox` | CheckBox | IsChecked: `True` |
| `lengthLabel` | Label | Text: `A hossz nem 12 betű (0)` |
| `lettersCheckBox` | CheckBox |  |
| `lettersLabel` | Label | Text: `Hibás betű van benne ()` |
| `addButton` | Button | Text: `Felvétel`; IsEnabled: `False` |
| `samplesCollectionView` | CollectionView |  |
| `countLabel` | Label | Text: `Szeletek száma: 0` |

> **Új elem: TextChanged és a nem koppintható CheckBox**
>
> - Az Entry `TextChanged` eseménye minden változáskor lefut: gépeléskor, törléskor és akkor is, ha a `Text` értékét a kód állítja be.
> - A MAUI CheckBoxnak nincs saját felirata, ezért egy Label kerül mellé, egy közös `HorizontalStackLayout` elembe. Ha ennek az `InputTransparent` értéke `True`, a benne lévő jelölőnégyzet nem veszi észre a koppintást, csak a kód állíthatja (`IsChecked`). Így visszajelzésre használható.
> - A nagybetűs billentyűzetet a konstruktorban kérheted: `sequenceEntry.Keyboard = Keyboard.Create(KeyboardFlags.CapitalizeCharacter);`

> **Új elem: CollectionView**
>
> A **CollectionView** görgethető lista. Az elemeket nem a vezérlőhöz adod hozzá, hanem egy gyűjteményhez, és a képernyő magától frissül:
>
> ```csharp
> private readonly ObservableCollection<string> samples = new();   // using System.Collections.ObjectModel;
>
> // a konstruktorban, az InitializeComponent(); után:
> samplesCollectionView.ItemsSource = samples;
>
> // új elem felvétele:
> samples.Add($"{sequence}, GC-arány: {percent:F0}%");
> ```
>
> Az elemek száma a `samples.Count`, minden elemet a `samples.Clear();` töröl. Sima `List<string>` ide nem jó, mert az nem szól a képernyőnek, ha változik.

> **Telefonon másképp**
>
> - Nagybetűs billentyűzettel is lehet kisbetűt írni, ezért a kód a szöveg nagybetűs változatával dolgozzon: `string sequence = (sequenceEntry.Text ?? "").ToUpper();`. Induláskor a `Text` értéke `null`, ezért kell a `?? ""`.
> - Az *Ellenőrizd* táblázat harmadik sorában a mezőben kisbetű is maradhat. A listába viszont mindig nagybetűvel kerüljön a szelet.

## Segítség

A szöveg betűit `foreach` ciklussal járhatod be, a változó típusa `char`:

```csharp
foreach (char letter in sequence)
{
    if (letter == 'A') { /* ... */ }
}
```

## Feladatok

| # | feladat |
|---|---|
| 1. | A szövegmező minden változásakor a program ellenőrizze a hosszt. Az első jelölőnégyzet legyen bejelölve, ha a szöveg nem 12 betűs, és zárójelben mindig mutassa az aktuális hosszt: `A hossz nem 12 betű (6)`. |
| 2. | Ugyanekkor gyűjtse ki azokat a betűket, amelyek nem A, C, G vagy T. A második jelölőnégyzet legyen bejelölve, ha van ilyen, és zárójelben sorolja fel őket: `Hibás betű van benne (XB)`. |
| 3. | A *Felvétel* gomb csak akkor legyen aktív, ha egyik jelölőnégyzet sincs bejelölve. |
| 4. | A *Felvétel* gomb számolja meg a szeletben a G és a C betűket, és számítsa ki, hány százalékát adják a 12 betűnek. |
| 5. | A szelet kerüljön a listába egészre kerekített százalékkal, ebben a formában: `GGCATCCGTAGC, GC-arány: 67%`. (A kerekítést a szövegen belül a `{percent:F0}` végzi el.) |
| 6. | Frissüljön a darabszám: `Szeletek száma: 3`. |
| 7. | Felvétel után a szövegmező ürüljön ki, és a kurzor kerüljön vissza bele. A két jelölőnégyzet és a gomb álljon vissza a kezdő állapotba. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1. feladat 10 perc · 2–3. feladat 15 perc · 4–5. feladat 15 perc · 6–7. feladat 5 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | az első jelölőnégyzet bejelölve, `(0)`; a gomb inaktív |
| rákattintasz egy jelölőnégyzetre | nem változik |
| `acgtacgtacgt` | nagybetűvel jelenik meg; egyik jelölőnégyzet sincs bejelölve, a gomb aktív |
| *Felvétel* | `ACGTACGTACGT, GC-arány: 50%`; `Szeletek száma: 1`; a mező üres, a gomb újra inaktív |
| `ACXTTBGGATTA` | `A hossz nem 12 betű (12)` bejelölés nélkül, `Hibás betű van benne (XB)` bejelölve; a gomb inaktív |
| `TTATGCATTAAC`, *Felvétel* | `TTATGCATTAAC, GC-arány: 25%` |
| `GGCATCCGTAGC`, *Felvétel* | `GGCATCCGTAGC, GC-arány: 67%`; `Szeletek száma: 3` |
| `ACXTTBG` | mindkét jelölőnégyzet bejelölve: `(7)` és `(XB)` |

A három felvett szelet után, egy hibás szöveg beírása közben a program így néz ki:

### WinFormsban

![A DNS-ellenőrző ablaka három felvett szelettel és egy hibás szöveggel](images/dna-checker-sample.svg)

### WPF-ben

![A DNS-ellenőrző ablaka három felvett szelettel és egy hibás szöveggel](images/dna-checker-sample.svg)

### MAUI-ban

![A DNS-ellenőrző képernyője telefonon, három felvett szelettel és egy hibás szöveggel](images/dna-checker-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- Minden hibás betű csak egyszer szerepeljen a felsorolásban.
- Ugyanazt a szeletet ne lehessen kétszer felvenni.
- Egy gomb írja ki a beírt szelet párját: az A párja T, a C párja G, és fordítva.

## Forrás

Az ötlet a 2020. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
