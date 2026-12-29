# Kincskereső

**Haladó mobilos feladat: helymeghatározás, engedélykérés, távolság számítása, folyamatos követés, rezgés.** Ajánlott idő: 90 perc.

Hideg… langyos… meleg… forró! A régi játékhoz most a telefon súgja, közeledsz-e. Elrejtesz valamit az udvaron, az app megjegyzi a helyét, a barátod pedig a telefonnal a kezében megkeresi.

**Cél:** az app egyetlen oldalból áll. Elmenti a kincs helyét és egy segítséget, keresés közben folyamatosan mutatja a távolságot, megmondja, hogy melegszik vagy hűl, és jelez, ha megvan a kincs.

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `TreasureHunt`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `searchButton`, `distanceLabel`.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnSearchClicked"`.
- A „melegszik vagy hűl” döntés külön osztályba kerüljön (például `Hunt`), amely nem használ vezérlőt, és csak távolságokat kap.
- A helyadat csak a telefonon maradjon, az app sehova ne küldje el.

## A felület vázlata

![A Kincskereső képernyője indulás előtt és keresés közben](images/treasure-hunt-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Kincskereső` |
| `hintEntry` | Entry | Placeholder: `segítség a keresőnek` |
| `hideButton` | Button | Text: `Itt rejtem el` |
| `hintLabel` | Label | Text: `Még nincs elrejtett kincs.` |
| `searchButton` | Button | Text: `Keresés indítása`; IsEnabled: `False` |
| `distanceLabel` | Label | Text: `– m`; FontSize: `60` |
| `stateLabel` | Label | üres szöveg |

## Segítség

> **Új elem: engedély**
>
> A hely személyes adat, ezért kétszer is engedélyt kell kérni. A `Platforms/Android/AndroidManifest.xml` fájlban, a `manifest` elemen belül felsorolod, mire lesz szükség:
>
> ```xml
> <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
> <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
> <uses-permission android:name="android.permission.VIBRATE" />
> ```
>
> Futás közben pedig a felhasználót is megkérdezed:
>
> ```csharp
> PermissionStatus status = await Permissions.RequestAsync<Permissions.LocationWhenInUse>();
> ```
>
> Csak akkor folytathatod, ha az eredmény `PermissionStatus.Granted`.

> **Új elem: a hely lekérése**
>
> Egyszer, legfeljebb 15 másodperc várakozással:
>
> ```csharp
> GeolocationRequest request = new(GeolocationAccuracy.Best, TimeSpan.FromSeconds(15));
> Location? location = await Geolocation.Default.GetLocationAsync(request);
> ```
>
> Az eredmény `null`, ha nem sikerült. Kikapcsolt helymeghatározásnál `FeatureNotEnabledException` keletkezik, ezt `try`–`catch` szerkezettel kapd el.
>
> Folyamatosan:
>
> ```csharp
> Geolocation.Default.LocationChanged += OnLocationChanged;
> GeolocationListeningRequest request = new(GeolocationAccuracy.Best, TimeSpan.FromSeconds(1));
> bool started = await Geolocation.Default.StartListeningForegroundAsync(request);
> ```
>
> A kezelőben az `e.Location` az új hely. A felületet a `MainThread.BeginInvokeOnMainThread(…)` hívásán belül módosítsd. A végén `StopListeningForeground()`, és iratkozz le az eseményről.
>
> Kikapcsolt helymeghatározásnál a `StartListeningForegroundAsync` is `FeatureNotEnabledException` kivételt dob. Ezt is kapd el, és ilyenkor is iratkozz le.

**Távolság két pont között:** `Location.CalculateDistance(a, b, DistanceUnits.Kilometers)`. Az eredmény kilométer, neked méter kell.

**Pontosság:** a telefon a szabad ég alatt is téved néhány métert, épületben többet. Ezért számít 10 méter már találatnak, és ezért nem jelent mozgást 2 méternél kisebb változás.

## A szabályok

| helyzet | felirat |
|---|---|
| a távolság legfeljebb 10 méter | `Megvan!` |
| ez az első mérés | `Indulj el!` |
| 2 méternél kevesebbet változott | `Egy helyben állsz.` |
| csökkent | `Melegszik!` |
| nőtt | `Hűl!` |

Felülről lefelé az első igaz sor számít. Az összehasonlítás alapja az a távolság, amelynél utoljára `Indulj el!`, `Melegszik!` vagy `Hűl!` volt a válasz. Így a lassú séta is észrevehető.

## Feladatok

| # | feladat |
|---|---|
| 1. | Írd meg a `Hunt` osztályt: egy metódusa kapja meg a távolságot méterben, és adja vissza a feliratot a szabályok szerint. Tudni lehessen róla, hogy megvan-e már a kincs. |
| 2. | Vedd fel az engedélyeket, és írj metódust, amely futás közben is kér. Elutasításkor üzenet jelenjen meg, és az app fusson tovább. |
| 3. | Az *Itt rejtem el* gomb kérje le a helyet, és mentse el a segítséggel együtt. Üres segítségnél vagy sikertelen helymeghatározásnál üzenet jelenjen meg, és a korábbi kincs maradjon meg. |
| 4. | A kincs elrejtése után látszódjon a segítség, és legyen használható a *Keresés indítása* gomb. A kincs maradjon meg az app újraindítása után is. |
| 5. | A *Keresés indítása* gombra kezdődjön el a folyamatos követés, a gomb felirata `Leállítás` legyen. Újabb megnyomásra álljon le. Ha a telefonon ki van kapcsolva a helymeghatározás, üzenet jelenjen meg, és az app fusson tovább. |
| 6. | Minden új helynél frissüljön a távolság egész méterben (`56 m`) és a felirat. |
| 7. | Ha megvan a kincs, a telefon rezegjen egyet, és a követés álljon le. |
| 8. | Ha az oldal eltűnik, a követés akkor is álljon le, mert a folyamatos helymeghatározás gyorsan meríti az akkumulátort. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1. feladat 15 perc · 2–4. feladat 30 perc · 5–8. feladat 30 perc.

## Ellenőrizd

A helyet emulátoron a `⋯` gomb (*Extended controls*) *Location* lapján állíthatod be: írd be a koordinátákat, majd küldd el a telefonnak (*Set location*). A lépéseket egymás után végezd; a hosszúság végig `19.0400`.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| első indítás | `Még nincs elrejtett kincs.`; a *Keresés indítása* nem használható |
| üres segítséggel *Itt rejtem el* | üzenet |
| elutasítod az engedélyt | üzenet; az app tovább fut |
| szélesség: `47.5000`; segítség: `a nagy fa alatt`; *Itt rejtem el*, az engedélyt megadod | `Segítség: a nagy fa alatt`; a *Keresés indítása* használható |
| szélesség: `47.5010`, *Keresés indítása* | `111 m`, `Indulj el!` |
| szélesség: `47.5005` | `56 m`, `Melegszik!` |
| szélesség: `47.5020` | `222 m`, `Hűl!` |
| szélesség: `47.50005` | `6 m`, `Megvan!`; a gombon újra `Keresés indítása` |
| bezárod az appot, és újra elindítod | a segítség megmaradt |
| kikapcsolod a telefon helymeghatározását, *Keresés indítása* | üzenet; a gombon továbbra is `Keresés indítása` |

Ha ugyanaz a hely többször is megérkezik, közben az `Egy helyben állsz.` felirat is megjelenhet.

## Továbbfejlesztési lehetőségek

- A távolság színe is jelezzen: kék, ha messze van, piros, ha közel.
- Lehessen több kincset is elrejteni, és egymás után keresni őket.
- Az iránytű (`Compass`) mutassa az utat: ehhez ki kell számolnod, merre van a kincs északhoz képest.
