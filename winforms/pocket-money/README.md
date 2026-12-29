# Zsebpénz-napló

**Kezdő Windows Forms-feladat tippekkel: eseménykezelés, számolás mezőkben, megerősítő ablak, a végén a `ComboBox` használata.** Ajánlott idő: 60 perc.

Hétfőn még megvan a heti zsebpénz, péntekre valahogy mindig elfogy, és senki sem tudja, hová. Készíts egy egyszerű ablakos programot, amelybe beírod, mire mennyit költöttél, és amely azonnal megmutatja, mennyi maradt a heti keretből.

**Cél:** a program rögzíti a kiadásokat, összeadja őket, és kiírja, mennyi maradt a heti keretből. A program egyetlen ablakból (Formból) áll. **Az 1–9. lépés ComboBox nélkül is megoldható**, a kategóriát választó ComboBox csak a 10. lépéstől kell.

## Követelmények

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `PocketMoneyGUI`.
- Egyetlen Form, `FrmPocketMoney` néven. Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

## A felület vázlata

![A Zsebpénz-napló ablakának vázlata a vezérlők helyével](images/pocket-money-sketch.svg)

## Vezérlők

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

## Feladatok

**Alapváltozat, ComboBox nélkül**

1. A *Kilépés* gombra a program záródjon be.
2. A *Rögzítés* gombra a kiadás kerüljön a listába ebben a formában: `mozijegy – 2200 Ft`.
3. Ha a megnevezés üres, a *Rögzítés* ne vegyen fel semmit, hanem jelenjen meg egy hibaüzenet (MessageBox, hiba ikonnal).

   > Tipp: `string.IsNullOrEmpty(txtName.Text)`. A hibaüzenet után a `return;` kilép a metódusból, így a rögzítés többi része nem fut le.

4. Sikeres rögzítés után a megnevezés mező ürüljön ki, az összeg álljon vissza 100-ra, és a kurzor kerüljön vissza a megnevezés mezőbe.

   > Tipp: a kurzort a `txtName.Focus();` teszi vissza a mezőbe.

5. Minden rögzítés után frissüljön a darabszám: `Kiadások száma: 3`.
6. A program tartsa nyilván az elköltött összeget (mező a Form osztályban), és minden rögzítés után írja ki: `Elköltve: 3300 Ft`.

   > Tipp: a mezőt a Form osztályban, a konstruktor fölött vedd fel: `private decimal spent = 0;`. A NumericUpDown `Value` tulajdonsága `decimal`, ezért a mező is az.

7. Minden rögzítés után írd ki, mennyi maradt (heti keret mínusz elköltött összeg): `Maradt: 1700 Ft`. Ha a maradék negatív, a felirat legyen piros, különben fekete.

   > Tipp: a betűszínt a `ForeColor` tulajdonság adja: `lblRemaining.ForeColor = Color.Red;`. A maradékot nem kell külön mezőben tárolni, mindig kiszámolható: `nudBudget.Value - spent`.

8. Ha a felhasználó átírja a heti keretet, a maradék azonnal számolódjon újra, gombnyomás nélkül (a NumericUpDown `ValueChanged` eseménye).

   > Tipp: a konstruktorban iratkozz fel: `nudBudget.ValueChanged += ` és nyomj Tabot. A generált metódusban ugyanazt számold és írd ki, mint a 7. lépésben.

9. Az *Új hét* gomb kérdezzen rá Igen/Nem gombokkal, hogy valóban törölje-e a heti kiadásokat. Igen esetén ürüljön ki a lista, a darabszám és az elköltött összeg legyen 0, a maradék pedig a heti keret, fekete betűvel. Nem esetén ne változzon semmi.

   > Tipp: a `MessageBox.Show` visszaadja, melyik gombot nyomták meg: ha `MessageBoxButtons.YesNo`-val hívod, az eredményt hasonlítsd a `DialogResult.Yes`-hez. A listát az `lstExpenses.Items.Clear();` üríti.

**Kategóriák, ComboBoxszal**

10. Rögzítéskor kategóriát is kelljen választani. A lista sora így nézzen ki: `[szórakozás] mozijegy – 2200 Ft`. Ha nincs kiválasztott kategória, jelenjen meg hibaüzenet, és ne kerüljön semmi a listába. Sikeres rögzítés után a választás törlődjön, hogy a következő kiadásnál újra választani kelljen.
11. A program külön tartsa nyilván az **étel** kategóriájú kiadásokat is, és írja ki: `Ebből étel: 2750 Ft`. Az *Új hét* ezt is nullázza.

    > Tipp: kell egy második mező is (például `food`). Rögzítéskor nézd meg, hogy a `cmbCategory.Text` éppen `"étel"`-e.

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

![A Zsebpénz-napló ablaka négy kiadás után](images/pocket-money-sample.svg)

## Továbbfejlesztési lehetőségek

- A *Rögzítés* gomb csak akkor legyen kattintható, ha a megnevezés mező nem üres (TextBox `TextChanged`, Button `Enabled`).
- Amikor a maradék először megy 0 alá, jelenjen meg egy figyelmeztető üzenet. A következő kiadásnál már ne jelenjen meg újra.
- A maradékot a rögzítésnél és a keret átírásakor is ki kell számolni. Írd meg ezt egyetlen saját metódusban, és mindkét helyről azt hívd meg.
- Ha már tanultál fájlkezelést: kilépéskor mentsd a lista sorait egy szövegfájlba.
