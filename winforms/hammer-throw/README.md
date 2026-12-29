# Kalapácsvetés

**Vizsgaszintű asztali feladat: adatfájl beolvasása saját osztályba, választás legördülő listából, kép megjelenítése, helyezés kiszámítása.** Ajánlott idő: 75 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

A 2012-es londoni olimpián Pars Krisztián nyerte a férfi kalapácsvetést. A selejtezőben mindenki legfeljebb háromszor dobott, és a legjobb tizenkettő jutott a döntőbe. Készíts programot, amely a selejtező bármelyik résztvevőjének megmutatja a dobásait, az eredményét, a helyezését és a zászlaját.

**Cél:** a program egyetlen ablakból áll. Induláskor beolvassa a versenyzőket, és mindig a listából kiválasztott versenyző adatait mutatja.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `HammerThrowGUI`.
- Egyetlen Form, `FrmHammerThrow` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `HammerThrowGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `athleteComboBox`, `resultTextBlock`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## Az adatfájl

A [`hammer-throw.txt`](hammer-throw.txt) a selejtező eredményeit tartalmazza. UTF-8 kódolású, az első sora fejléc, az elválasztó pontosvessző. Így kezdődik:

```csv
Név;Csoport;NemzetÉsKód;D1;D2;D3
A. G. Kruger;B;Egyesült Államok (USA);X;72,13;X
Alekszej Zagornij;B;Oroszország (RUS);71,02;72,52;X
Alexander Smith;A;Nagy-Britannia (GBR);72,59;74,71;73,21
```

| oszlop | tartalom |
|---|---|
| `Név` | a versenyző neve, minden név egyszer szerepel |
| `Csoport` | a selejtező csoportja: `A` vagy `B` |
| `NemzetÉsKód` | az ország neve, utána zárójelben a hárombetűs kódja; az országnév több szóból is állhat |
| `D1`, `D2`, `D3` | a három dobás méterben, **tizedesvesszővel**; `X`: érvénytelen dobás; `-`: a versenyző már nem dobott, mert 78 méternél nagyobbal biztosan továbbjutott |

A zászlók a [`flags.zip`](flags.zip) fájlban vannak, a képek neve az ország kódja kisbetűvel, például `hun.png`. A szövegfájl a projekt `data` mappájába, a kicsomagolt képek a `data\flags` mappába kerüljenek.

A program a projekt `data` mappájából olvasson, relatív útvonallal:

```csharp
private const string DataFolder = @"..\..\..\data";
```

(A program a `bin\Debug\net10.0-windows` mappából fut, onnan három szinttel feljebb van a projekt mappája.)

## A felület vázlata

![A Kalapácsvetés ablakának vázlata a vezérlők helyével](images/hammer-throw-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Versenyző:*, *Csoport:*, *Nemzet:*, *Dobások:*, *Eredmény:*, *Helyezés:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmHammerThrow` | Form | Text: `Kalapácsvetés`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbAthlete` | ComboBox | DropDownStyle: `DropDownList` |
| `lblGroup`, `lblCountry`, `lblThrows`, `lblPlace` | Label | Text: `–` |
| `lblResult` | Label | Text: `–`; félkövér betűvel (Font → Bold: `True`) |
| `picFlag` | PictureBox | SizeMode: `Zoom`; Size: `180; 112` |

> **Új elem: PictureBox**
>
> - A **PictureBox** képet jelenít meg. Ha a képet kódból, fájlból töltöd be, elég megadni az útvonalát: `picFlag.ImageLocation = path;`
> - A zászlók mérete eltér. A `SizeMode = Zoom` a képet arányosan a vezérlő méretéhez igazítja.
> - A ComboBox `SelectedIndexChanged` eseménye akkor is lefut, ha a kiválasztott elemet a kód állítja be.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Kalapácsvetés`; ResizeMode: `CanMinimize` |
| `athleteComboBox` | ComboBox |  |
| `groupTextBlock`, `countryTextBlock`, `throwsTextBlock`, `placeTextBlock` | TextBlock | Text: `–` |
| `resultTextBlock` | TextBlock | Text: `–`; FontWeight: `Bold` |
| `flagImage` | Image | Width: `180`; Height: `112` |

> **Új elem: Image**
>
> - Az **Image** képet jelenít meg, és arányosan igazítja a saját méretéhez. Ha a képet kódból, fájlból töltöd be, teljes útvonal kell neki (`using System.Windows.Media.Imaging;`):
>
> ```csharp
> string path = Path.GetFullPath(Path.Combine(DataFolder, "flags", "hun.png"));
> flagImage.Source = new BitmapImage(new Uri(path));
> ```
>
> - A `System.IO` névteret WPF-projektben neked kell megadnod: `using System.IO;`
> - A ComboBox `SelectionChanged` eseménye akkor is lefut, ha a kiválasztott elemet a kód állítja be.

## Segítség

- Útvonal összerakása részekből: `Path.Combine(DataFolder, "flags", "hun.png")`.
- A `(` helyét a szövegben az `IndexOf('(')` adja meg, egy részletét a `Substring(start, length)` vágja ki.
- A tizedesvesszős szám beolvasása a gép nyelvi beállításától függ. Ha megadod a magyar kultúrát, mindenhol jó lesz (`using System.Globalization;`):

```csharp
double length = double.Parse("72,13", new CultureInfo("hu-HU"));
```

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts `Athlete` osztályt egy versenyző adatainak tárolására. A konstruktora a fájl egy sorát kapja meg, és az ország nevét meg a kódját külön tulajdonságba teszi. |
| 2. | Az `Athlete` osztály tudja megadni a versenyző eredményét: ez a legnagyobb érvényes dobása. Ha nem volt érvényes dobása, az eredmény legyen 0. |
| 3. | Induláskor a program olvassa be a fájlt egy listába, és töltse fel a nevekkel a legördülő listát. |
| 4. | Ezután legyen kiválasztva Pars Krisztián, és jelenjenek meg az adatai. |
| 5. | Ha a felhasználó másik nevet választ, azonnal az ő adatai jelenjenek meg: csoport, nemzet a kóddal (`Magyarország (HUN)`), a három dobás úgy, ahogy a fájlban áll, és az eredmény (`79,37 m`). |
| 6. | Jelenjen meg az ország zászlója is. |
| 7. | A program számolja ki a helyezést: eggyel több, mint ahány versenyzőnek nagyobb az eredménye. Az első tizenkét helynél a szám után ez is álljon: `12. (döntős)`, a többinél csak a szám: `13.` |
| 8. | Akinek nem volt érvényes dobása, annál az eredmény helyén `nincs érvényes dobás`, a helyezésnél `–` álljon. |

**Időbeosztás (javaslat):** projekt, adatfájlok és felület 20 perc · 1–2. feladat 20 perc · 3–6. feladat 20 perc · 7–8. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | a listában 41 név; kiválasztva Pars Krisztián: `B`, `Magyarország (HUN)`, `77,11`, `79,37`, `-`; `79,37 m`; `1. (döntős)`; magyar zászló |
| Primož Kozmus | `A`, `Szlovénia (SLO)`, `78,12`, `-`, `-`; `78,12 m`; `3. (döntős)` |
| Valerij Szvjatoha | `Fehéroroszország (BLR)`; `74,69 m`; `12. (döntős)` |
| Eivind Henriksen | `Norvégia (NOR)`; `74,62 m`; `13.` |
| A. G. Kruger | `Egyesült Államok (USA)`: a két szóból álló név is teljes |
| Alexander Smith | `Nagy-Britannia (GBR)` |
| Paweł Fajdek | `X`, `X`, `X`; `nincs érvényes dobás`; a helyezés `–`; lengyel zászló |

Indítás után a program így néz ki:

![A Kalapácsvetés ablaka Pars Krisztián adataival](images/hammer-throw-sample.svg)

## Továbbfejlesztési lehetőségek

- Legyen egy *Csak a döntősök* jelölőnégyzet, amely a listában csak a legjobb tizenkettőt hagyja meg.
- A nevek a helyezés sorrendjében álljanak a listában.
- Az *Előző* és a *Következő* gombbal is lehessen lépkedni a versenyzők között.

## Forrás

A 2021. májusi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_emelt/e_infoism_21maj_fl.pdf). A szöveget átfogalmaztuk, a feladatot csak a grafikus programra szűkítettük. Az adatok és a zászlók képei az eredeti forráscsomagból valók; az adatfájlban egy elírást javítottunk.
