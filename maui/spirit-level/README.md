# Vízmérték

**Középhaladó mobilos feladat: gyorsulásmérő olvasása, dőlésszög számítása, vezérlő mozgatása, rezgés.** Ajánlott idő: 60 perc.

Felkerült a polc, de mintha ferde lenne. Vízmérték nincs otthon, telefon viszont van, és a telefon tudja, merre van a lefelé. Készíts belőle vízmértéket!

**Cél:** az app egyetlen oldalból áll. A gyorsulásmérőből kiszámolja, merre és hány fokkal dől a lefektetett telefon, ezt egy mozgó buborékkal is mutatja, és jelez, amikor vízszintes.

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `SpiritLevel`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `bubbleBorder`, `sideLabel`.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnResetClicked"`.
- A számolás külön osztályba kerüljön (például `Tilt`), amely nem használ vezérlőt.

## A felület vázlata

![A Vízmérték képernyője ferde és vízszintes telefonnal](images/spirit-level-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Vízmérték` |
| – | Border | számlap: 280 × 280; StrokeShape: `RoundRectangle 140` |
| – | Border | középső kör: 60 × 60; StrokeShape: `RoundRectangle 30` |
| `bubbleBorder` | Border | buborék: 50 × 50; StrokeShape: `RoundRectangle 25`; BackgroundColor: `Orange` |
| `sideLabel`, `lengthLabel` | Label | `Oldalra: –`, `Hosszában: –` |
| `stateLabel` | Label | üres szöveg |
| – | Button | Text: `Nullázás` |

A két kör és a buborék egyetlen `Grid` ugyanazon cellájába kerüljön, középre igazítva: ami később áll a XAML-ben, az van felül.

## Segítség

> **Új elem: gyorsulásmérő**
>
> A gyorsulásmérő a nehézségi erőt is érzi, ezért megmutatja, hogyan áll a telefon. Az értékeket g-ben adja: 1 g a nehézségi gyorsulás.
>
> ```csharp
> Accelerometer.Default.ReadingChanged += OnReadingChanged;
> Accelerometer.Default.Start(SensorSpeed.UI);
>
> private void OnReadingChanged(object? sender, AccelerometerChangedEventArgs e)
> {
>     double x = e.Reading.Acceleration.X;    // oldalra
>     double y = e.Reading.Acceleration.Y;    // hosszában
> }
> ```
>
> - Az asztalon fekvő telefonnál X és Y közel 0, Z közel 1. Ha a telefon jobb széle van feljebb, X pozitív; ha a teteje, Y pozitív.
> - Az `OnAppearing()` metódusban indítsd el, az `OnDisappearing()` metódusban állítsd le (`Stop()`), és iratkozz le az eseményről. A bekapcsolva felejtett érzékelő fogyasztja az akkumulátort.
> - Az `Accelerometer.Default.IsSupported` megmondja, van-e ilyen érzékelő a telefonban.

**A dőlésszög:** `Math.Asin(x) * 180 / Math.PI`. Az `Asin` csak −1 és 1 közötti számot fogad el, de ha megrázod a telefont, az érték ennél nagyobb is lehet. Előbb vágd le: `Math.Clamp(x, -1, 1)`.

**A buborék helye:** a `TranslationX` és a `TranslationY` tolja el a vezérlőt a rendes helyéről. A pozitív X jobbra, a pozitív Y **lefelé** visz. A buborék mindig a magasabb oldal felé mozog, mint az igazi vízmértékben.

> **Új elem: rövid jelzés**
>
> A `HapticFeedback.Default.Perform(HapticFeedbackType.Click);` egy koppintásnyit rezeg. Engedély kell hozzá: a `Platforms/Android/AndroidManifest.xml` fájlban, a `manifest` elemen belül: `<uses-permission android:name="android.permission.VIBRATE" />`.

## Feladatok

| # | feladat |
|---|---|
| 1. | Írj metódust, amely a g-ben mért értékből szöget számol. A túl nagy értékeket vágja le. |
| 2. | Az oldal megjelenésekor induljon el a mérés, eltűnésekor álljon le. Ha a telefonban nincs gyorsulásmérő, ezt írja ki az app, és ne álljon le hibával. |
| 3. | A két felirat mutassa a dőlést egy tizedesjegyre: `Oldalra: 5,7°`, `Hosszában: -2,1°`. |
| 4. | A buborék mozogjon a dőléssel arányosan. 20 foknál érje el a számlap szélét, és nagyobb dőlésnél se menjen ki belőle. |
| 5. | Ha mindkét irányban 1 foknál kisebb a dőlés, a buborék legyen zöld, és jelenjen meg a `Vízszintes!` felirat. Különben a buborék narancssárga, a felirat üres. |
| 6. | Amikor a telefon vízszintes lesz, rezegjen egy rövidet. Csak egyszer, ne minden mérésnél. |
| 7. | A *Nullázás* gomb a telefon mostani helyzetét tekintse vízszintesnek: a kiírt szög mindkét irányban ehhez képest számítson. |
| 8. | A nullázás értéke maradjon meg az app újraindítása után is (`Preferences`). |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 20 perc · 4–6. feladat 15 perc · 7–8. feladat 10 perc.

## Ellenőrizd

Emulátoron a telefont a `⋯` gomb (*Extended controls*) *Virtual sensors* lapján forgathatod. A tizedesvessző a telefon nyelvétől függ: angol nyelvű telefonon `5.7°` jelenik meg, ez nem hiba.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a telefon az asztalon fekszik, a képernyője felfelé néz | mindkét szög 0 körül; ha az asztal vízszintes, zöld buborék és `Vízszintes!` |
| a jobb szélét megemeled | az *Oldalra* érték pozitív; a buborék jobbra megy |
| a tetejét megemeled | a *Hosszában* érték pozitív; a buborék felfelé megy |
| függőlegesen tartod | a *Hosszában* érték 90 körül; a buborék a számlap szélén marad |
| megrázod | az app nem áll le hibával |
| ferdén tartod, *Nullázás* | mindkét szög 0 körül, zöld buborék |
| bezárod az appot, és újra elindítod | a nullázás megmaradt |

Az 1. feladat metódusát külön is kipróbálhatod: `0.5` g-re pontosan 30 fokot kell adnia.

## Továbbfejlesztési lehetőségek

- A buborék ne ugráljon: a kiírt érték az utolsó tíz mérés átlaga legyen.
- Legyen egy gomb, amely törli a nullázást.
- Készíts második lapot a függőleges vízmértéknek: a falhoz állított telefon a polc szélét méri.
