# Bükk Maraton

**Kezdő asztali feladat: választás legördülő listából, idő beolvasása és ellenőrzése, számolás két mértékegységben.** Ajánlott idő: 45 perc.

> WinFormsban és WPF-ben is megoldhatod. Ami eltér, külön szerepel.

A Bükk Maratonon hegyi kerékpárosok indulnak öt különböző távon. A célban mindenki megkapja az idejét, de a versenyzőket inkább az érdekli, milyen gyorsan tekertek. Készíts programot, amely a távból és az időből kiszámolja az átlagsebességet.

**Cél:** a program egyetlen ablakból áll. A felhasználó kiválasztja a távot, beírja az időt, a program pedig kiírja az átlagsebességet km/h-ban és m/s-ban. Hibás időnél üzenetet ad.

## Követelmények

### WinFormsban

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `MarathonSpeedGUI`.
- Egyetlen Form, `FrmMarathonSpeed` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

### WPF-ben

- **.NET 10** WPF-projekt (*WPF Application* sablon, **nem** *WPF App (.NET Framework)*), a neve `MarathonSpeedGUI`.
- Egyetlen ablak, a `MainWindow`. A vezérlők neve végén ott legyen a típusuk, például `timeTextBox`, `calculateButton`.
- Az elrendezést `Grid` és `StackPanel` adja, a vezérlőket ne margókkal tologasd a helyükre.
- Az eseményekre a XAML-ben iratkozz fel, például `Click="…_Click"`.

## A felület vázlata

![A Bükk Maraton ablakának vázlata a vezérlők helyével](images/marathon-speed-sketch.svg)

## Vezérlők

### WinFormsban

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Táv:*, *Idő [óra:perc:mp]:* …) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmMarathonSpeed` | Form | Text: `Bükk Maraton`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbDistance` | ComboBox | DropDownStyle: `DropDownList`; Items: az öt táv |
| `txtTime` | TextBox | Text: `1:00:00` |
| `btnCalculate` | Button | Text: `Számol` |
| `lblKmh`, `lblMs` | Label | üres szöveg; Font: félkövér |
| `lblError` | Label | üres szöveg; ForeColor: `Firebrick` |

> **Új elem: ComboBox és AcceptButton**
>
> - A lista elemeit a designerben, az `Items` tulajdonság szerkesztőjében adhatod meg, soronként egyet.
> - A `DropDownList` stílus miatt a felhasználó csak választani tud, beírni nem.
> - A `SelectedIndex` a kiválasztott elem helye, **0-tól számolva**. A designerben nem állítható be, ezért a konstruktorban add meg: `cmbDistance.SelectedIndex = 3;`
> - Ha a Form `AcceptButton` tulajdonsága a `btnCalculate`, a gomb az Enter billentyűre is működik.

### WPF-ben

A nevek csak példák, a típusra utaló végződés viszont kötelező. A csak feliratként szolgáló TextBlockokat nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `MainWindow` | Window | Title: `Bükk Maraton`; ResizeMode: `CanMinimize` |
| `distanceComboBox` | ComboBox | öt `ComboBoxItem`; SelectedIndex: `3` |
| `timeTextBox` | TextBox | Text: `1:00:00` |
| `calculateButton` | Button | Content: `Számol`; IsDefault: `True` |
| `kmhTextBlock`, `msTextBlock` | TextBlock | üres szöveg; FontWeight: `Bold` |
| `errorTextBlock` | TextBlock | üres szöveg; Foreground: `Firebrick` |

> **Új elem: ComboBox és IsDefault**
>
> ```xml
> <ComboBox x:Name="distanceComboBox" SelectedIndex="3">
>     <ComboBoxItem Content="Mini – 16 km"/>
>     <ComboBoxItem Content="Rövid – 38 km"/>
> </ComboBox>
> ```
>
> - A `SelectedIndex` a kiválasztott elem helye, **0-tól számolva**.
> - Az `IsDefault="True"` beállítású gomb az Enter billentyűre is működik.
> - A `SelectionChanged` esemény a XAML-ben beállított `SelectedIndex` miatt már az ablak felépülése közben is lefut, amikor az alsó feliratok még nem léteznek. A kezelő ezért csak akkor töröljön, ha az `IsInitialized` értéke `true`.

## A távok

| elem a listában | táv |
|---|---|
| `Mini – 16 km` | 16 km |
| `Rövid – 38 km` | 38 km |
| `Pedelec – 54 km` | 54 km |
| `Közép – 57 km` | 57 km |
| `Hosszú – 94 km` | 94 km |

## Segítség

Az időt a `TimeSpan` típus tárolja. A `TryParseExact` csak azt a szöveget fogadja el, amelyik pontosan a megadott mintát követi:

```csharp
bool isTime = TimeSpan.TryParseExact(text, @"h\:mm\:ss", CultureInfo.InvariantCulture, out TimeSpan time);
```

A `CultureInfo` miatt a fájl elejére kell a `using System.Globalization;` sor. Az eredményből a `time.TotalHours` az időt órában, a `time.TotalSeconds` másodpercben adja meg, tizedes törtként.

A távokat tedd egy tömbbe, ugyanabban a sorrendben, mint a listában: így a kiválasztott elem helye egyben a táv helye is.

## Feladatok

| # | feladat |
|---|---|
| 1. | Töltsd fel a legördülő listát az öt távval. Induláskor a *Közép* legyen kiválasztva, az idő mezőjében pedig `1:00:00` álljon. |
| 2. | A *Számol* gomb olvassa be az időt óra:perc:másodperc formában. |
| 3. | Ha a beírt szöveg nem ilyen, vagy az idő nulla, piros betűvel ez jelenjen meg: `Hibás idő! Így add meg: 2:45:30`. Ilyenkor a két eredmény helye legyen üres. |
| 4. | Jó időnél a program számolja ki az átlagsebességet km/h-ban, két tizedesjegyre kerekítve. |
| 5. | Írja ki az átlagsebességet m/s-ban is, szintén két tizedesjeggyel. A kerekített km/h-értékből ne számolj tovább, mert pontatlan lesz. |
| 6. | Sikeres számolásnál tűnjön el a korábbi hibaüzenet. |
| 7. | Ha a felhasználó másik távot választ, a régi eredmény tűnjön el, mert már nem ahhoz a távhoz tartozik. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 15 perc · 4–7. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | kiválasztva a `Közép – 57 km`; az idő `1:00:00` |
| *Számol* | `57,00` km/h és `15,83` m/s |
| az idő `3:12:45`, *Számol* | `17,74` km/h és `4,93` m/s |
| átváltasz a `Mini – 16 km` távra | mindkét eredmény eltűnik |
| *Számol* | `4,98` km/h és `1,38` m/s |
| az idő `0:48:00`, *Számol* | `20,00` km/h és `5,56` m/s |
| az idő `0:00:00`, majd `1:75:00`, majd `két óra` | mindháromszor hibaüzenet, eredmény nélkül |
| `Hosszú – 94 km`, az idő `4:42:00`, *Számol* | `20,00` km/h; a hibaüzenet eltűnik |

## Így néz ki

A program a *Közép* táv számolása után:

![A Bükk Maraton ablaka, 57 km és 3:12:45 eredményével](images/marathon-speed-sample.svg)

## Továbbfejlesztési lehetőségek

- Írd ki azt is, hány perc alatt tett meg a versenyző egy kilométert.
- A Pedelec távon elektromos rásegítésű kerékpárral indulnak. Ennél a távnál jelenjen meg egy megjegyzés erről.
- Gyűjtsd listába a kiszámolt eredményeket, és emeld ki a leggyorsabbat.

## Forrás

A 2022. októberi középszintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_kozep/k_infoism_22okt_fl.pdf). A szöveget átfogalmaztuk, a feladatot kiegészítettük. A verseny távjai az eredeti feladatból valók.
