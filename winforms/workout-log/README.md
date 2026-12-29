# Edzésnapló

**Kezdő feladat: vezérlők és beállításaik, eseménykezelés, a beírt adat ellenőrzése és összegzés egy mezőben.** Ajánlott idő: 45 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

Az edződ azt kérte, hogy a héten minél többet mozogj, és jegyezd fel, mit csináltál. Papírra írni unalmas, ezért készíts egy kis ablakos programot: beírod, mit sportoltál és hány percig, a program összeadja a perceket, és megmutatja, megvan-e a heti célod.

**Cél:** a program egyetlen ablakból áll. Rögzíti az edzéseket, megszámolja és összeadja őket, és összeveti az összeget a heti céloddal. A feladat az asztali alkalmazások alapjait gyakoroltatja: vezérlők és beállításaik, események, mező az ablak osztályában, hibaüzenet, egész szám beolvasása és publikus GitHub-repó.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `WorkoutLogGUI`.
- Egyetlen Form, `FrmWorkoutLog` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `WorkoutLogGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `addButton`, `minutesTextBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `WorkoutLogGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `activityEntry`, `totalLabel`.
- Az elrendezést `Grid` adja. A lista a `Grid` csillagos (`*`) sorába kerüljön: ott megkapja a maradék helyet, és görgethető lesz.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnAddClicked"`.

## A felület vázlata

### WinFormsban

![Az Edzésnapló ablakának vázlata a vezérlők helyével](images/workout-sketch.svg)

### WPF-ben

![Az Edzésnapló ablakának vázlata a vezérlők helyével](images/workout-sketch.svg)

### MAUI-ban

![Az Edzésnapló telefonos képernyőjének vázlata a vezérlők helyével](images/workout-sketch.maui.svg)

## Vezérlők

### WinFormsban

A vezérlők nevei csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Mozgásforma:*, *Időtartam (perc):*, *Heti cél (perc):*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmWorkoutLog` | Form | Text: `Edzésnapló`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtActivity` | TextBox | PlaceholderText: `pl. futás` |
| `nudMinutes` | NumericUpDown | Minimum: `5`; Maximum: `300`; Increment: `5`; Value: `30` |
| `btnAdd` | Button | Text: `Hozzáadás` |
| `lstWorkouts` | ListBox | |
| `lblCount` | Label | Text: `Edzések száma: 0` |
| `lblTotal` | Label | Text: `Összesen: 0 perc`; félkövér betűvel (Font → Bold: `True`) |
| `txtGoal` | TextBox | |
| `btnCheck` | Button | Text: `Ellenőrzés` |
| `lblResult` | Label | Text: `Még nincs ellenőrizve.` |
| `btnExit` | Button | Text: `Kilépés` |

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Edzésnapló`; ResizeMode: `CanMinimize` |
| `activityTextBox` | TextBox |  |
| `minutesTextBox` | TextBox | Text: `30` |
| `addButton` | Button | Content: `Hozzáadás` |
| `workoutsListBox` | ListBox | Height: `120` |
| `countTextBlock` | TextBlock | Text: `Edzések száma: 0` |
| `totalTextBlock` | TextBlock | Text: `Összesen: 0 perc`; FontWeight: `Bold` |
| `goalTextBox` | TextBox |  |
| `checkButton` | Button | Content: `Ellenőrzés` |
| `resultTextBlock` | TextBlock | Text: `Még nincs ellenőrizve.` |
| `exitButton` | Button | Content: `Kilépés` |

> **Új elem: szám bekérése TextBoxból**
>
> A WPF-ben nincs gyári számléptető vezérlő (olyan, amilyet a vázlat nyilakkal mutat), ezért a számot szövegmezőbe írja a felhasználó. Bármit beírhat, így a kódnak kell ellenőriznie:
>
> ```csharp
> if (!int.TryParse(minutesTextBox.Text, out int minutes) || minutes < 5 || minutes > 300)
> {
>     // hibaüzenet, majd return;
> }
> ```
>
> Az időtartam 5 és 300 perc között lehet. Hibás időtartamnál a *Hozzáadás* ne vegyen fel semmit, hanem jelenjen meg hibaüzenet.

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Edzésnapló` |
| `activityEntry` | Entry | Placeholder: `pl. futás` |
| `minutesLabel` | Label | Text: `30 perc` |
| `minutesStepper` | Stepper | Minimum: `5`; Maximum: `300`; Increment: `5`; Value: `30` |
| – | Button | Text: `Hozzáadás` |
| `workoutsCollectionView` | CollectionView |  |
| `countLabel` | Label | Text: `Edzések száma: 0` |
| `totalLabel` | Label | Text: `Összesen: 0 perc`; FontAttributes: `Bold` |
| `goalEntry` | Entry | Keyboard: `Numeric` |
| – | Button | Text: `Ellenőrzés` |
| `resultLabel` | Label | Text: `Még nincs ellenőrizve.` |

> **Új elem: CollectionView**
>
> A **CollectionView** görgethető lista. Az elemeket nem a vezérlőhöz adod hozzá, hanem egy gyűjteményhez, és a képernyő magától frissül:
>
> ```csharp
> private readonly ObservableCollection<string> workouts = new();   // using System.Collections.ObjectModel;
>
> // a konstruktorban, az InitializeComponent(); után:
> workoutsCollectionView.ItemsSource = workouts;
>
> // új elem felvétele:
> workouts.Add($"{activityEntry.Text} – {minutes} perc");
> ```
>
> Az elemek száma a `workouts.Count`, minden elemet a `workouts.Clear();` töröl. Sima `List<string>` ide nem jó, mert az nem szól a képernyőnek, ha változik.

> **Új elem: Stepper**
>
> A **Stepper** csak egy `−` és egy `+` gomb, a számot nem írja ki, ezért kell mellé egy Label. Az értéke a `Value`, a típusa `double`: `int minutes = (int)minutesStepper.Value;`. A `ValueChanged` eseménye minden változáskor lefut. A XAML-ben a `ValueChanged` legyen az utolsó attribútum, különben már a kezdőérték beállításakor lefut.

> **Telefonon másképp**
>
> - **1. feladat:** *Kilépés* gomb nincs, az appból a telefon saját gombjával vagy mozdulatával lépsz ki. Helyette ezt oldd meg: a `−` és a `+` gombra a felirat kövesse a beállított időtartamot, például `35 perc`.
> - **3. és 8. feladat:** `MessageBox` helyett: `await DisplayAlertAsync("Hiányzó adat", "…", "Rendben");` Ikonja nincs. Az `await` miatt a metódus elé `async` kell: `private async void OnAddClicked(object? sender, EventArgs e)`.
> - **7. feladat:** a betűszín a `TextColor`: `totalLabel.TextColor = Colors.Green;`. Sötét témájú telefonon a felirat eleinte nem fekete, hanem fehér.
> - **8. feladat:** a hibás szöveget nem kell kijelölni. Maradjon meg, és a kurzor kerüljön vissza a mezőbe: `goalEntry.Focus();`.
> - **Hibás szám:** a számbillentyűzeten nincsenek betűk. Ahol az *Ellenőrizd* táblázat a `sok` szót írja be, ott te írj tizedes számot, vagy hagyd üresen a mezőt.
> - Az *Ellenőrizd* táblázat utolsó sora (*Kilépés*) elmarad.

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Kilépés* gombra a program záródjon be. |
| 2. | A *Hozzáadás* gombra az edzés kerüljön a listába ebben a formában: `futás – 30 perc`. |
| 3. | Ha a mozgásforma mező üres, a *Hozzáadás* ne vegyen fel semmit, hanem jelenjen meg egy hibaüzenet (`MessageBox`, hiba ikonnal). |
| 4. | Sikeres hozzáadás után a mozgásforma mező ürüljön ki, és a kurzor kerüljön vissza bele. |
| 5. | Minden hozzáadás után frissüljön a darabszám: `Edzések száma: 3`. |
| 6. | A program tartsa nyilván az összes percet (mező az ablak osztályában), és minden hozzáadás után írja ki: `Összesen: 95 perc`. |
| 7. | Ha az összes perc eléri a 150-et, a felirat legyen zöld. |
| 8. | Az *Ellenőrzés* gomb olvassa be a heti célt. Ha a beírt szöveg nem egész szám, jelenjen meg hibaüzenet, és utána a hibás szöveg legyen kijelölve a mezőben. Különben írja ki, mennyi hiányzik még (`Még 55 perc hiányzik.`), vagy ha az összes perc már eléri a célt, azt, hogy `Megvan a heti cél!` |
| 9. | A solution kerüljön fel egy GitHub-repóba: amikor a felület kész, töltsd fel; amikor a kód is kész, commitold és pushold újra. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · GitHub-repó 5 perc · 1–5. feladat 10 perc · 6–8. feladat 10 perc · commit és push 5 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| üres mozgásformával *Hozzáadás* | hibaüzenet, a lista üres marad |
| `futás`, 30 perc, *Hozzáadás* | `futás – 30 perc` a listában, `Edzések száma: 1`, `Összesen: 30 perc`, a mező üres, benne a kurzor |
| `úszás`, 45 perc; `jóga`, 20 perc | `Edzések száma: 3`, `Összesen: 95 perc`, fekete betűvel |
| heti cél: `150`, *Ellenőrzés* | `Még 55 perc hiányzik.` |
| heti cél: `sok`, *Ellenőrzés* | hibaüzenet, a `sok` szöveg kijelölve |
| `kerékpár`, 60 perc | `Összesen: 155 perc` **zöld** betűvel |
| heti cél: `150`, *Ellenőrzés* | `Megvan a heti cél!` |
| *Kilépés* | a program bezárul |

Három edzés és egy ellenőrzés után a program így néz ki:

### WinFormsban

![Az Edzésnapló ablaka három edzés és egy ellenőrzés után](images/workout-sample.svg)

### WPF-ben

![Az Edzésnapló ablaka három edzés és egy ellenőrzés után](images/workout-sample.svg)

### MAUI-ban

![Az Edzésnapló képernyője telefonon, három edzés és egy ellenőrzés után](images/workout-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- Az *Ellenőrzés* eredménye legyen zöld, ha megvan a cél, és piros, ha még hiányzik valamennyi.
- Sikeres hozzáadás után az időtartam álljon vissza 30 percre.
- Legyen egy *Új hét* gomb, amely Igen/Nem gombokkal rákérdez, valóban törölje-e az edzéseket (`MessageBoxButtons.YesNo`). Igen esetén ürüljön ki a lista, és minden felirat álljon vissza a kezdő szövegre.
