# Szobanövények

**Haladó mobilos feladat: SQLite-adatbázis a telefonon, felvétel, módosítás, törlés, számított állapot, rendezés.** Ajánlott idő: 120 perc.

A kaktusz vízbe fulladt, a fikusz kiszáradt. Aki sok növényt tart, annak nehéz fejben tartani, melyiket mikor kell öntözni. Készíts naplót, amely megmondja, ki szomjas ma!

**Cél:** az app egyetlen oldalból áll. A növényeket a telefonon lévő SQLite-adatbázisban tárolja, kiszámolja, melyiket mikor kell öntözni, és a legszomjasabbat teszi előre.

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `PlantCare`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `nameEntry`, `plantsCollectionView`.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnAddClicked"`.
- Az adatbázis kezelése külön osztályba kerüljön (például `PlantDatabase`), amely nem használ vezérlőt.
- Az adatbázisfájl az app saját mappájában legyen: `Path.Combine(FileSystem.AppDataDirectory, "plants.db3")`.

## A felület vázlata

![A Szobanövények képernyője: a lista és a növényre koppintva megjelenő választék](images/plant-care-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Szobanövények` |
| `nameEntry` | Entry | Placeholder: `a növény neve` |
| `intervalLabel` | Label | Text: `7 naponta kér vizet` |
| `intervalStepper` | Stepper | Minimum: `1`; Maximum: `60`; Value: `7` |
| `wateredDatePicker` | DatePicker | a kezdő és a legkésőbbi dátum a mai nap |
| – | Button | Text: `Felvétel` |
| `plantsCollectionView` | CollectionView | SelectionMode: `Single`; EmptyView: `Még nincs növényed.` |

A lista a `Grid` csillagos (`*`) sorába kerüljön, különben nem görgethető.

## Segítség

> **Új elem: SQLite a telefonon**
>
> Az SQLite egyetlen fájlban tárolja az adatbázist, szerver nem kell hozzá. Telepítsd a `sqlite-net-pcl` NuGet-csomagot (legalább az 1.11-es változatot). A táblát egy osztály írja le:
>
> ```csharp
> using SQLite;
>
> public class Plant
> {
>     [PrimaryKey, AutoIncrement]
>     public int Id { get; set; }
>
>     public string Name { get; set; } = "";
> }
> ```
>
> A műveletek, mindegyik elé `await` kell:
>
> ```csharp
> SQLiteAsyncConnection connection = new(filePath);
> await connection.CreateTableAsync<Plant>();     // ha már létezik, nem bántja
> List<Plant> plants = await connection.Table<Plant>().ToListAsync();
> await connection.InsertAsync(plant);            // az Id-t az adatbázis adja
> await connection.UpdateAsync(plant);
> await connection.DeleteAsync(plant);
> ```
>
> Amit nem kell tárolni, mert kiszámolható, elé `[Ignore]` kerüljön.

> **Új elem: választék egy elemhez**
>
> A telefonon nincs jobb kattintás. Egy listaelem műveleteit így kínálhatod fel:
>
> ```csharp
> string? choice = await DisplayActionSheetAsync("Fikusz", "Mégse", "Törlés", "Megöntöztem");
> ```
>
> A visszakapott szöveg a kiválasztott gomb felirata. Ha a felhasználó mellé koppint, nem kapsz gombfeliratot, ezért csak az ismert szövegekre reagálj.

**Hány nap van hátra?** Az utolsó öntözés napjához add hozzá a napok számát (`AddDays`), és vond ki belőle a mai napot: `(nextDate - DateTime.Today).Days`. Ez negatív, ha már el is múlt.

**Dátum:** a `DatePicker` `Date` tulajdonsága üres is lehet, ezért így olvasd ki: `wateredDatePicker.Date ?? DateTime.Today`.

## Feladatok

| # | feladat |
|---|---|
| 1. | Írd meg a `Plant` osztályt: azonosító, név, hány naponta kér vizet, mikor kapott utoljára. A hátralévő napok számát tulajdonság számolja ki, ez ne kerüljön az adatbázisba. |
| 2. | Írd meg az adatbázist kezelő osztályt: lista lekérése, felvétel, módosítás, törlés. |
| 3. | A léptető változásakor kövesse a felirat: `10 naponta kér vizet`. |
| 4. | A *Felvétel* gomb mentse el a növényt, ürítse ki a név mezőjét, és frissítse a listát. Üres névnél üzenet jelenjen meg, és ne kerüljön semmi az adatbázisba. |
| 5. | A lista minden sorában a növény neve és az állapota álljon: `30 nap múlva`, `ma`, vagy ha már elmúlt: `2 napja szomjas!`. |
| 6. | Elöl a legszomjasabb növény álljon. Akiknek egyszerre kell víz, azok névsorban kövessék egymást. |
| 7. | Egy növényre koppintva jelenjen meg a választék: *Megöntöztem*, *Törlés*, *Mégse*. A *Megöntöztem* a mai napot mentse el utolsó öntözésnek. |
| 8. | A *Törlés* előbb kérdezzen rá, és csak *Igen* válaszra töröljön. |
| 9. | Az adatok maradjanak meg az app bezárása után is. |

**Időbeosztás (javaslat):** projekt, NuGet-csomag, felület 25 perc · 1–2. feladat 35 perc · 3–6. feladat 35 perc · 7–9. feladat 25 perc.

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| első indítás | `Még nincs növényed.` |
| üres névvel *Felvétel* | üzenet; a lista üres marad |
| `Kaktusz`, 30 nap, ma | `Kaktusz`, `30 nap múlva` |
| `Páfrány`, 3 nap, az utolsó öntözés három napja | a lista elején: `Páfrány`, `ma` |
| `Fikusz`, 7 nap, az utolsó öntözés kilenc napja | a sorrend: `Fikusz` (`2 napja szomjas!`), `Páfrány` (`ma`), `Kaktusz` (`30 nap múlva`) |
| `Fikusz`, *Megöntöztem* | a sorrend: `Páfrány`, `Fikusz` (`7 nap múlva`), `Kaktusz` |
| `Fikusz`, *Mégse* | nem változik semmi; utána újra rá lehet koppintani |
| `Fikusz`, *Törlés*, *Nem* | megmarad |
| `Fikusz`, *Törlés*, *Igen* | `Páfrány`, `Kaktusz` |
| bezárod az appot, és újra elindítod | `Páfrány`, `Kaktusz` |

## Továbbfejlesztési lehetőségek

- A szomjas növények állapota piros legyen.
- Kerüljön külön oldalra a felvétel, és ugyanott lehessen módosítani is a növény adatait.
- Legyen második tábla az öntözések naplójának, és a növény oldalán látszódjon, hányszor kapott vizet az elmúlt hónapban.
- Lehessen fényképet készíteni a növényről (`MediaPicker`).
