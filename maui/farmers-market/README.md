# Termelői piac

**Középhaladó mobilos feladat: beépített adatfájl, két fül, részletek oldal, kedvencek megjegyzése.** Ajánlott idő: 90 perc.

A Dombalji Termelői Piacon tíz árus kínálja a portékáját, de nem mindegyik van ott minden nap, és a szombati tömegben nehéz megtalálni a kedvencedet. Készíts zsebben hordható piaci kalauzt!

**Cél:** az app három oldalból áll. Az első fülön az összes árus látszik, a másodikon csak a kedvencek; egy árusra koppintva megnyílnak a részletei.

## Az adatfájl

A [`stalls.csv`](stalls.csv) UTF-8 kódolású, az első sora fejléc, a mezőket pontosvessző választja el. Másold a projekt `Resources/Raw` mappájába.

```text
név;áru;hely;napok;leírás
Csipkebogyó Lekvárműhely;lekvár, szörp;4;szombat;Erdei gyümölcsből főzött lekvárok, cukor nélkül is.
```

Az árusok névsorban állnak. A hely az asztal száma a piacon, mindenkinek más.

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `FarmersMarket`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `stallsCollectionView`, `favoriteSwitch`.
- Az eseményekre a XAML-ben iratkozz fel, például `SelectionChanged="OnStallSelected"`.
- Egy árus adatai a `Stall` osztályba kerüljenek.
- Az árusok listája közös: egyetlen helyen, például egy statikus `StallStore` osztályban legyen, és a fájlt csak egyszer olvassa be.

## A felület vázlata

![A Termelői piac három képernyője: árusok, részletek, kedvencek](images/farmers-market-sketch.svg)

## Oldalak

| oldal | mi van rajta? |
|---|---|
| `StallsPage` | `CollectionView` az összes árussal |
| `FavoritesPage` | `CollectionView` a kedvencekkel; ha nincs egy sem: `Még nincs kedvenced.` (`EmptyView`) |
| `StallDetailsPage` | az árus minden adata és egy `Kedvenc` kapcsoló (`Switch`) |

## Segítség

> **Új elem: fájl az app csomagjában**
>
> A `Resources/Raw` mappa fájljai bekerülnek az appba. Megnyitni így lehet:
>
> ```csharp
> using Stream stream = await FileSystem.OpenAppPackageFileAsync("stalls.csv");
> using StreamReader reader = new(stream);
> ```
>
> Az `await` miatt a metódus `async Task` legyen. Az oldal `OnAppearing()` metódusából hívd meg, amely ilyenkor `protected override async void OnAppearing()`.

> **Új elem: fülek és részletek oldal**
>
> - A két fül az `AppShell.xaml` fájlban, egy `TabBar` elemen belül két `ShellContent`.
> - A részletek oldalt az `AppShell` konstruktorában jegyzed be: `Routing.RegisterRoute(nameof(StallDetailsPage), typeof(StallDetailsPage));`
> - Megnyitás és az árus átadása:
>
> ```csharp
> Dictionary<string, object> parameters = new() { { "Stall", stall } };
> await Shell.Current.GoToAsync(nameof(StallDetailsPage), parameters);
> ```
>
> - A részletek oldal az `IQueryAttributable` interfésszel veszi át: az `ApplyQueryAttributes` metódusban `(Stall)query["Stall"]`.

**Kijelölés:** az eseménykezelőben a kijelölést rögtön töröld (`SelectedItem = null`), különben ugyanarra az árusra másodszor hiába koppintasz. A törlés is kiváltja az eseményt, ezért előbb nézd meg, hogy a kijelölt elem nem `null`-e.

## Feladatok

| # | feladat |
|---|---|
| 1. | Írd meg a `Stall` osztályt. A konstruktora egy sort kapjon, és abból töltse fel az adatokat. |
| 2. | Olvasd be a fájlt az app első oldalának megjelenésekor. Ha visszatérsz az oldalra, ne olvassa be újra. |
| 3. | Készítsd el a két fület: `Árusok` és `Kedvencek`. |
| 4. | Az *Árusok* listájában minden árus két sorban jelenjen meg: félkövéren a neve, alatta az áru és a hely: `kenyér, péksütemény · 1. hely`. |
| 5. | Egy árusra koppintva nyíljon meg a részletek oldala az összes adatával. Visszalépés után ugyanarra az árusra koppintva is nyíljon meg. |
| 6. | A részletek oldalán a `Kedvenc` kapcsoló mutassa, kedvenc-e az árus, és lehessen vele változtatni. |
| 7. | A *Kedvencek* fülön csak a kedvencek látszódjanak, és a lista mindig friss legyen, amikor a fülre lépsz. Innen is nyíljanak meg a részletek. |
| 8. | A kedvencek maradjanak meg az app bezárása után is. Elég a helyük számát eltárolni egyetlen szövegben, például `1;5` (`Preferences`). |

**Időbeosztás (javaslat):** projekt és adatfájl 15 perc · 1–4. feladat 35 perc · 5–6. feladat 20 perc · 7–8. feladat 20 perc.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | tíz árus, az első a Csipkebogyó Lekvárműhely, az utolsó a Zakatoló Szörpös |
| *Kedvencek* fül | `Még nincs kedvenced.` |
| *Árusok*, Felhő Pékség | áru: kenyér, péksütemény; hely: 1.; kedd, szerda, szombat; a kapcsoló kikapcsolva |
| bekapcsolod a `Kedvenc` kapcsolót, visszalépsz, és megint megnyitod | a kapcsoló bekapcsolva maradt |
| a Mézes Mackó is kedvenc, *Kedvencek* fül | Felhő Pékség, Mézes Mackó |
| a *Kedvencek* fülről megnyitod a Felhő Pékséget, kikapcsolod, visszalépsz | csak a Mézes Mackó látszik |
| bezárod az appot, és újra elindítod | a *Kedvencek* fülön a Mézes Mackó |
| háromszor váltasz a fülek között, utána *Árusok* | továbbra is tíz árus van, nem több |

## Továbbfejlesztési lehetőségek

- Az *Árusok* fölött legyen keresőmező (`SearchBar`), amely a névben és az áruban is keres.
- Egy kapcsoló szűrje ki azokat, akik ma nincsenek a piacon.
- A lista a hely száma szerint is legyen rendezhető, hogy sorban végig lehessen járni.
