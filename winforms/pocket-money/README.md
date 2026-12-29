# Zsebpénz-napló

**Kezdő feladat tippekkel: eseménykezelés, számolás mezőkben, megerősítő ablak, a végén választás legördülő listából.** Ajánlott idő: 60 perc.

> WinFormsban, WPF-ben és MAUI-ban is megoldhatod. Ami eltér, külön szerepel.

Hétfőn még megvan a heti zsebpénz, péntekre valahogy mindig elfogy, és senki sem tudja, hová. Készíts egy egyszerű ablakos programot, amelybe beírod, mire mennyit költöttél, és amely azonnal megmutatja, mennyi maradt a heti keretből.

**Cél:** a program rögzíti a kiadásokat, összeadja őket, és kiírja, mennyi maradt a heti keretből. A program egyetlen ablakból áll. **Az 1–9. lépés legördülő lista nélkül is megoldható**, a kategóriát választó lista csak a 10. lépéstől kell.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `PocketMoneyGUI`.
- Egyetlen Form, `FrmPocketMoney` néven. Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `PocketMoneyGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `addButton`, `amountTextBox`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

### MAUI-ban

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `PocketMoneyGUI`. Az app Androidon fusson, emulátoron vagy telefonon. A sablon képét, feliratait és számlálóját töröld.
- Egyetlen oldal, a `MainPage`. Ahol a leírás ablakot említ, ott ezt az oldalt értsd rajta.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `nameEntry`, `spentLabel`.
- Az elrendezést `Grid` adja. A lista a `Grid` csillagos (`*`) sorába kerüljön: ott megkapja a maradék helyet, és görgethető lesz.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnAddClicked"`.

## A felület vázlata

### WinFormsban

![A Zsebpénz-napló ablakának vázlata a vezérlők helyével](images/pocket-money-sketch.svg)

### WPF-ben

![A Zsebpénz-napló ablakának vázlata a vezérlők helyével](images/pocket-money-sketch.svg)

### MAUI-ban

![A Zsebpénz-napló telefonos képernyőjének vázlata a vezérlők helyével](images/pocket-money-sketch.maui.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmPocketMoney` | Form | Text: `Zsebpénz-napló`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `nudBudget` | NumericUpDown | Minimum: `0`; Maximum: `100000`; Increment: `500`; Value: `5000` |
| `txtName` | TextBox | PlaceholderText: `mire költöttél?` |
| `nudAmount` | NumericUpDown | Minimum: `1`; Maximum: `50000`; Increment: `10`; Value: `100` |
| `cmbCategory` | ComboBox | DropDownStyle: `DropDownList`; Items: `étel`, `közlekedés`, `szórakozás`, `egyéb` |
| `btnAdd` | Button | Text: `Rögzítés` |
| `lstExpenses` | ListBox | |
| `lblCount`, `lblSpent` | Label | `Kiadások száma: 0`, `Elköltve: 0 Ft` |
| `lblRemaining` | Label | `Maradt: 5000 Ft`, félkövér betűvel |
| `lblFood` | Label | `Ebből étel: 0 Ft` |
| `btnNewWeek`, `btnExit` | Button | `Új hét`, `Kilépés` |

> **Új elem: ComboBox** (csak a 10. lépéstől kell)
>
> - A **ComboBox** legördülő lista: a felhasználó a lenyíló elemek közül egyet választ. Az elemeket a Designerben, az `Items` tulajdonságnál veheted fel, soronként egyet.
> - `DropDownStyle = DropDownList` beállítással a felhasználó nem gépelhet bele, csak választhat.
> - A `SelectedIndex` megmondja, hányadik elem van kiválasztva, **0-tól számolva**. Ha semmi nincs kiválasztva, az értéke `-1`. Ugyanígy állíthatod is: `cmbCategory.SelectedIndex = -1;` törli a választást.
> - A kiválasztott elem szövegét a `Text` tulajdonság adja meg:
>
> ```csharp
> if (cmbCategory.SelectedIndex == -1) { /* nincs kiválasztva semmi */ }
> string category = cmbCategory.Text;   // pl. "étel"
> ```

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Zsebpénz-napló`; ResizeMode: `CanMinimize` |
| `budgetTextBox` | TextBox | Text: `5000` |
| `nameTextBox` | TextBox |  |
| `amountTextBox` | TextBox | Text: `100` |
| `categoryComboBox` | ComboBox | négy `ComboBoxItem`: `étel`, `közlekedés`, `szórakozás`, `egyéb` |
| `addButton` | Button | Content: `Rögzítés` |
| `expensesListBox` | ListBox | Height: `110` |
| `countTextBlock`, `spentTextBlock` | TextBlock | `Kiadások száma: 0`, `Elköltve: 0 Ft` |
| `remainingTextBlock` | TextBlock | `Maradt: 5000 Ft`; FontWeight: `Bold` |
| `foodTextBlock` | TextBlock | `Ebből étel: 0 Ft` |
| `newWeekButton`, `exitButton` | Button | Content: `Új hét`, `Kilépés` |

> **Új elem: szám bekérése TextBoxból**
>
> A WPF-ben nincs gyári számléptető vezérlő (olyan, amilyet a vázlat nyilakkal mutat), ezért a számot szövegmezőbe írja a felhasználó. Bármit beírhat, így a kódnak kell ellenőriznie:
>
> ```csharp
> if (!int.TryParse(amountTextBox.Text, out int amount) || amount < 1 || amount > 50000)
> {
>     // hibaüzenet, majd return;
> }
> ```
>
> Hibás összegnél a *Rögzítés* ne vegyen fel semmit, hanem jelenjen meg hibaüzenet.

> **Új elem: ComboBox** (csak a 10. lépéstől kell)
>
> ```xml
> <ComboBox x:Name="categoryComboBox">
>     <ComboBoxItem Content="étel"/>
>     <ComboBoxItem Content="közlekedés"/>
> </ComboBox>
> ```
>
> - A **ComboBox** legördülő lista: a felhasználó a lenyíló elemek közül egyet választ, beleírni nem tud.
> - A `SelectedIndex` megmondja, hányadik elem van kiválasztva, **0-tól számolva**. Ha semmi nincs kiválasztva, az értéke `-1`. Ugyanígy állíthatod is: `categoryComboBox.SelectedIndex = -1;` törli a választást.
> - A kiválasztott elem szövegét a `Text` tulajdonság adja meg: `string category = categoryComboBox.Text;`

### MAUI-ban

A nevek csak példák, a típusra utaló végződés viszont kötelező. Ahol nincs név, ott a kód nem hivatkozik a vezérlőre.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Zsebpénz-napló` |
| `budgetEntry` | Entry | Keyboard: `Numeric`; Text: `5000` |
| `nameEntry` | Entry | Placeholder: `mire költöttél?`; ReturnType: `Next` |
| `amountEntry` | Entry | Keyboard: `Numeric`; Text: `100` |
| `categoryPicker` | Picker | Title: `kategória` |
| – | Button | Text: `Rögzítés` |
| `expensesCollectionView` | CollectionView |  |
| `countLabel`, `spentLabel` | Label | `Kiadások száma: 0`, `Elköltve: 0 Ft` |
| `remainingLabel` | Label | `Maradt: 5000 Ft`; FontAttributes: `Bold` |
| `foodLabel` | Label | `Ebből étel: 0 Ft` |
| – | Button | Text: `Új hét` |

> **Új elem: CollectionView**
>
> A **CollectionView** görgethető lista. Az elemeket nem a vezérlőhöz adod hozzá, hanem egy gyűjteményhez, és a képernyő magától frissül:
>
> ```csharp
> private readonly ObservableCollection<string> expenses = new();   // using System.Collections.ObjectModel;
>
> // a konstruktorban, az InitializeComponent(); után:
> expensesCollectionView.ItemsSource = expenses;
>
> // új elem felvétele:
> expenses.Add($"{nameEntry.Text} – {amount} Ft");
> ```
>
> Az elemek száma az `expenses.Count`, minden elemet az `expenses.Clear();` töröl. Sima `List<string>` ide nem jó, mert az nem szól a képernyőnek, ha változik.

> **Új elem: szám bekérése Entryből**
>
> A `Keyboard="Numeric"` csak a megjelenő billentyűzetet választja ki, az értéket nem ellenőrzi. A mező lehet üres, és tizedes szám is kerülhet bele, ezért a kódnak kell ellenőriznie:
>
> ```csharp
> if (!int.TryParse(amountEntry.Text, out int amount) || amount < 1 || amount > 50000)
> {
>     // hibaüzenet, majd return;
> }
> ```
>
> Hibás összegnél a *Rögzítés* ne vegyen fel semmit, hanem jelenjen meg hibaüzenet.

> **Új elem: Picker** (csak a 10. lépéstől kell)
>
> A **Picker** választólista: koppintásra felkínálja a lehetőségeket. Ezeket a konstruktorban adod meg:
>
> ```csharp
> categoryPicker.ItemsSource = new string[] { "étel", "közlekedés", "szórakozás", "egyéb" };
> ```
>
> - A `SelectedIndex` megmondja, hányadik elem van kiválasztva, **0-tól számolva**. Ha semmi nincs kiválasztva, az értéke `-1`. Ugyanígy állíthatod is: `categoryPicker.SelectedIndex = -1;` törli a választást.
> - A kiválasztott elem: `string category = (string)categoryPicker.SelectedItem!;`. Ezt csak akkor olvasd ki, ha van választás.

> **Telefonon másképp**
>
> - **1. feladat:** *Kilépés* gomb nincs, az appból a telefon saját gombjával vagy mozdulatával lépsz ki. Helyette ezt oldd meg: a megnevezés beírása után a billentyűzet *Tovább* gombjára a kurzor kerüljön az összeg mezőbe.
> - **3. és 9. feladat:** a `MessageBox` helyett a `DisplayAlertAsync` metódus jeleníti meg az üzenetet, ikon nélkül.
> - A fekete betű sötét témájú telefonon nem látszik. Állítsd az appot világosra: az `App.xaml.cs` konstruktorába, az `InitializeComponent();` után írd be: `UserAppTheme = AppTheme.Light;`

## Tippek a feladatokhoz

A szám a feladat sorszáma.

### WinFormsban

- **3.** `string.IsNullOrEmpty(txtName.Text)`. A hibaüzenet után a `return;` kilép a metódusból, így a rögzítés többi része nem fut le.
- **4.** A kurzort a `txtName.Focus();` teszi vissza a mezőbe.
- **6.** A mezőt a Form osztályban, a konstruktor fölött vedd fel: `private decimal spent = 0;`. A NumericUpDown `Value` tulajdonsága `decimal`, ezért a mező is az.
- **7.** A betűszínt a `ForeColor` tulajdonság adja: `lblRemaining.ForeColor = Color.Red;`. A maradékot nem kell külön mezőben tárolni, mindig kiszámolható: `nudBudget.Value - spent`.
- **8.** A konstruktorban iratkozz fel: `nudBudget.ValueChanged += ` és nyomj Tabot. A generált metódusban ugyanazt számold és írd ki, mint a 7. lépésben.
- **9.** A `MessageBox.Show` visszaadja, melyik gombot nyomták meg: ha `MessageBoxButtons.YesNo`-val hívod, az eredményt hasonlítsd a `DialogResult.Yes`-hez. A listát az `lstExpenses.Items.Clear();` üríti.
- **11.** Kell egy második mező is (például `food`). Rögzítéskor nézd meg, hogy a `cmbCategory.Text` éppen `"étel"`-e.

### WPF-ben

- **3.** `string.IsNullOrEmpty(nameTextBox.Text)`. A hibaüzenet után a `return;` kilép a metódusból, így a rögzítés többi része nem fut le.
- **4.** A kurzort a `nameTextBox.Focus();` teszi vissza a mezőbe.
- **6.** A mezőt az ablak osztályában, a konstruktor fölött vedd fel: `private int spent = 0;`.
- **7.** A betűszínt a `Foreground` tulajdonság adja: `remainingTextBlock.Foreground = Brushes.Red;`. A maradékot nem kell külön mezőben tárolni, mindig kiszámolható a keretből és az elköltött összegből.
- **8.** A `budgetTextBox` `TextChanged` eseményére iratkozz fel. Ez már az ablak felépülése közben is lefut, amikor az alsó feliratok még nem léteznek, ezért a kezelő csak akkor számoljon, ha az `IsInitialized` értéke `true`. Gépelés közben a keret lehet üres vagy félkész is: ha a `TryParse` nem sikerül, `Maradt: –` jelenjen meg.
- **9.** A `MessageBox.Show` visszaadja, melyik gombot nyomták meg: ha `MessageBoxButton.YesNo`-val hívod, az eredményt hasonlítsd a `MessageBoxResult.Yes`-hez. A listát az `expensesListBox.Items.Clear();` üríti.
- **11.** Kell egy második mező is (például `food`). Rögzítéskor nézd meg, hogy a `categoryComboBox.Text` éppen `"étel"`-e. Ha a választást előbb törlöd, a `Text` is üres lesz.

### MAUI-ban

- **1.** A megnevezés mezőjének `Completed` eseményére iratkozz fel, a kezelőben az `amountEntry.Focus();` viszi át a kurzort.
- **3.** `string.IsNullOrEmpty(nameEntry.Text)`. Az üzenet: `await DisplayAlertAsync("Hiányzó adat", "…", "Rendben");`, a metódus elé pedig `async` kell: `private async void OnAddClicked(object? sender, EventArgs e)`. Az üzenet után a `return;` kilép a metódusból, így a rögzítés többi része nem fut le.
- **4.** A kurzort a `nameEntry.Focus();` teszi vissza a mezőbe.
- **6.** A mezőt az oldal osztályában, a konstruktor fölött vedd fel: `private int spent = 0;`.
- **7.** A betűszínt a `TextColor` tulajdonság adja: `remainingLabel.TextColor = Colors.Red;`. A maradékot nem kell külön mezőben tárolni, mindig kiszámolható a keretből és az elköltött összegből.
- **8.** A `budgetEntry` `TextChanged` eseményére iratkozz fel. A XAML-ben ez legyen az utolsó attribútum, különben már a kezdőérték beállításakor lefut, amikor az alsó feliratok még nem léteznek. Gépelés közben a keret lehet üres is: ha a `TryParse` nem sikerül, `Maradt: –` jelenjen meg.
- **9.** Két gombbal a `DisplayAlertAsync` `bool` értéket ad vissza, az *Igen* a `true`: `bool confirmed = await DisplayAlertAsync("Új hét", "Törlöd a heti kiadásokat?", "Igen", "Nem");`. A listát az `expenses.Clear();` üríti.
- **11.** Kell egy második mező is (például `food`). Rögzítéskor nézd meg, hogy a kiválasztott elem éppen `"étel"`-e. Olvasd ki egy változóba, mielőtt törlöd a választást.

## Feladatok

**Alapváltozat, legördülő lista nélkül**

1. A *Kilépés* gombra a program záródjon be.
2. A *Rögzítés* gombra a kiadás kerüljön a listába ebben a formában: `mozijegy – 2200 Ft`.
3. Ha a megnevezés üres, a *Rögzítés* ne vegyen fel semmit, hanem jelenjen meg egy hibaüzenet (`MessageBox`, hiba ikonnal).
4. Sikeres rögzítés után a megnevezés mező ürüljön ki, az összeg álljon vissza 100-ra, és a kurzor kerüljön vissza a megnevezés mezőbe.
5. Minden rögzítés után frissüljön a darabszám: `Kiadások száma: 3`.
6. A program tartsa nyilván az elköltött összeget (mező az ablak osztályában), és minden rögzítés után írja ki: `Elköltve: 3300 Ft`.
7. Minden rögzítés után írd ki, mennyi maradt (heti keret mínusz elköltött összeg): `Maradt: 1700 Ft`. Ha a maradék negatív, a felirat legyen piros, különben fekete.
8. Ha a felhasználó átírja a heti keretet, a maradék azonnal számolódjon újra, gombnyomás nélkül.
9. Az *Új hét* gomb kérdezzen rá Igen/Nem gombokkal, hogy valóban törölje-e a heti kiadásokat. Igen esetén ürüljön ki a lista, a darabszám és az elköltött összeg legyen 0, a maradék pedig a heti keret, fekete betűvel. Nem esetén ne változzon semmi.

**Kategóriák, legördülő listával**

10. Rögzítéskor kategóriát is kelljen választani. A lista sora így nézzen ki: `[szórakozás] mozijegy – 2200 Ft`. Ha nincs kiválasztott kategória, jelenjen meg hibaüzenet, és ne kerüljön semmi a listába. Sikeres rögzítés után a választás törlődjön, hogy a következő kiadásnál újra választani kelljen.
11. A program külön tartsa nyilván az **étel** kategóriájú kiadásokat is, és írja ki: `Ebből étel: 2750 Ft`. Az *Új hét* ezt is nullázza.

## Ellenőrizd

A heti keret induláskor 5000 Ft. A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| üres megnevezéssel *Rögzítés* | hibaüzenet, a lista üres marad |
| `szendvics`, 650 Ft, étel | `[étel] szendvics – 650 Ft`, `Elköltve: 650 Ft`, `Maradt: 4350 Ft`; a megnevezés mező üres, az összeg 100, a kurzor a megnevezés mezőben |
| `buszjegy`, 450 Ft, közlekedés; `mozijegy`, 2200 Ft, szórakozás | `Kiadások száma: 3`, `Elköltve: 3300 Ft`, `Maradt: 1700 Ft` |
| `pizza`, 2100 Ft, étel | `Elköltve: 5400 Ft`, `Maradt: -400 Ft` **piros** betűvel, `Ebből étel: 2750 Ft` |
| a heti keretet 6000-re állítod | `Maradt: 600 Ft` fekete betűvel, gombnyomás nélkül |
| `kakaó`, 300 Ft, kategória nélkül | hibaüzenet, a lista nem változik |
| *Új hét*, majd *Nem* | semmi nem változik |
| *Új hét*, majd *Igen* | üres lista, `Kiadások száma: 0`, `Elköltve: 0 Ft`, `Maradt: 6000 Ft`, `Ebből étel: 0 Ft` |

Négy kiadás után (a heti keret még 5000 Ft) a program így néz ki:

### WinFormsban

![A Zsebpénz-napló ablaka négy kiadás után](images/pocket-money-sample.svg)

### WPF-ben

![A Zsebpénz-napló ablaka négy kiadás után](images/pocket-money-sample.svg)

### MAUI-ban

![A Zsebpénz-napló képernyője telefonon, négy kiadás után](images/pocket-money-sample.maui.svg)

## Továbbfejlesztési lehetőségek

- A *Rögzítés* gomb csak akkor legyen kattintható, ha a megnevezés mező nem üres.
- Amikor a maradék először megy 0 alá, jelenjen meg egy figyelmeztető üzenet. A következő kiadásnál már ne jelenjen meg újra.
- A maradékot a rögzítésnél és a keret átírásakor is ki kell számolni. Írd meg ezt egyetlen saját metódusban, és mindkét helyről azt hívd meg.
- Ha már tanultál fájlkezelést: kilépéskor mentsd a lista sorait egy szövegfájlba.
