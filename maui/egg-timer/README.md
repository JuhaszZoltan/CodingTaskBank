# Lágy tojás

**Kezdő mobilos feladat: választólista, visszaszámláló időzítővel, rezgés, megjegyzett beállítás.** Ajánlott idő: 60 perc.

A lágy tojás titka a pontos idő. Fél perc késés, és már nem lehet mártogatni bele a pirítóst. Készíts konyhai időzítőt telefonra: kiválasztod, milyen tojást szeretnél, és az app szól, amikor kész.

**Cél:** az app egyetlen oldalból áll. Visszaszámol a választott időtől nulláig, a végén rezeg és üzenetet mutat, és megjegyzi, milyen tojást szeretsz.

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `EggTimer`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `stylePicker`, `timeLabel`.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnStartClicked"`.

## A felület vázlata

![A Lágy tojás képernyője indulás előtt és visszaszámlálás közben](images/egg-timer-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Lágy tojás` |
| `stylePicker` | Picker | Title: `Milyen legyen a tojás?` |
| `timeLabel` | Label | Text: `00:00`; FontSize: `72` |
| `startButton` | Button | Text: `Indítás` |

A választható tojások:

| felirat | idő |
|---|---|
| `lágy (4 perc)` | 4 perc |
| `krémes (7 perc)` | 7 perc |
| `kemény (10 perc)` | 10 perc |
| `próba (10 másodperc)` | 10 másodperc; ezzel kipróbálhatod az appot |

## Segítség

> **Új elem: időzítő**
>
> Az időzítő megadott időnként lefuttat egy metódust. A konstruktorban hozd létre:
>
> ```csharp
> timer = Dispatcher.CreateTimer();               // mező: private readonly IDispatcherTimer timer;
> timer.Interval = TimeSpan.FromMilliseconds(250);
> timer.Tick += OnTimerTick;
> ```
>
> A `timer.Start()` indítja, a `timer.Stop()` leállítja, a `timer.IsRunning` megmondja, fut-e.

> **Új elem: a hátralévő idő**
>
> Az időzítő nem óra: késhet, és a háttérben lévő appot a telefon meg is állíthatja. Ezért ne a lefutásokat számold. Induláskor jegyezd meg, mikor lesz vége, és mindig ebből számolj:
>
> ```csharp
> endTime = DateTime.Now.AddSeconds(240);         // mező: private DateTime endTime;
>
> TimeSpan remaining = endTime - DateTime.Now;
> int seconds = (int)Math.Ceiling(remaining.TotalSeconds);
> ```
>
> Kétjegyű kiírás: `$"{seconds / 60:00}:{seconds % 60:00}"`

> **Új elem: rezgés, ébren tartott képernyő, megjegyzett érték**
>
> - Rezgés: `Vibration.Default.Vibrate(TimeSpan.FromSeconds(1));`. Engedély kell hozzá: a `Platforms/Android/AndroidManifest.xml` fájlban, a `manifest` elemen belül: `<uses-permission android:name="android.permission.VIBRATE" />`. Az emulátor nem rezeg.
> - A képernyő nem kapcsol ki: `DeviceDisplay.Current.KeepScreenOn = true;`
> - Megjegyzett érték: `Preferences.Set("egg_style", 2);`, kiolvasni így lehet: `Preferences.Get("egg_style", -1)`. A második érték akkor kell, ha még nem mentettél semmit.

## Feladatok

| # | feladat |
|---|---|
| 1. | A választólista a konstruktorban kapja meg a négy tojást (`ItemsSource`). Választás után a nagy felirat mutassa a teljes időt: `04:00`. |
| 2. | Ha nincs választás, az *Indítás* gombra üzenet jelenjen meg (`DisplayAlertAsync`), és ne induljon el semmi. |
| 3. | Az *Indítás* gombra kezdődjön el a visszaszámlálás. A felirat másodpercenként változzon. |
| 4. | Visszaszámlálás közben a gomb felirata `Leállítás` legyen, a választólista pedig ne legyen használható. A *Leállítás* gombra álljon vissza minden a kezdő állapotba, a felirat a teljes időre. |
| 5. | Amikor letelt az idő, a felirat `00:00` legyen, a telefon rezegjen egy másodpercig, és jelenjen meg a `Kész a tojás!` üzenet. Az üzenet bezárása után az app álljon készen a következő tojásra. |
| 6. | A hátralévő idő akkor is legyen pontos, ha közben másik appra váltottál. |
| 7. | Visszaszámlálás közben ne kapcsoljon ki a képernyő. Utána újra kikapcsolhasson. |
| 8. | Az app jegyezze meg az utolsó választást, és a következő indításkor azt ajánlja fel. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–4. feladat 25 perc · 5–6. feladat 10 perc · 7–8. feladat 10 perc.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| első indítás, *Indítás* | üzenet; a visszaszámlálás nem indul el |
| `lágy (4 perc)` | `04:00` |
| *Indítás* | `03:59`, `03:58`, …; a gombon `Leállítás`; a választólista nem nyílik le |
| átváltasz egy másik appra, fél perc múlva visszajössz | a felirat is fél perccel kevesebbet mutat |
| *Leállítás* | `04:00`; a gombon `Indítás` |
| `próba (10 másodperc)`, *Indítás* | tíz másodperc múlva `00:00`, rezgés, `Kész a tojás!` |
| bezárod az üzenetet | `00:10`; a gombon `Indítás` |
| bezárod az appot, és újra elindítod | a `próba (10 másodperc)` van kiválasztva |

## Továbbfejlesztési lehetőségek

- Az idő mellett haladjon egy `ProgressBar` is.
- A tojás mérete is számítson: a nagy tojás fél perccel tovább főjön.
- Az app számolja, hány tojást főztél már, és ezt is jegyezze meg.
