# Mézeskalács-műhely

**Alapvizsga-szintű Windows Forms-feladat: `ComboBox` feltöltése kódból, készlet nyilvántartása mezőkben, hibaüzenet a felületen.** Ajánlott idő: 60 perc.

Egy kis műhely december 1-jétől 24-éig süt és árul mézeskalácsot. Ami aznap nem kel el, azt másnap árulják tovább. A pultnál esténként papírra írják, mennyi sült és mennyi fogyott, de a maradékot rendszeresen elszámolják. Készíts nekik programot, amely a napi két számból mindig kiszámolja a készletet.

**Cél:** a program egyetlen ablakból (Formból) áll. Napról napra rögzíti a sütést és az eladást, kiszámolja a készletet, és nem enged lehetetlen adatot felvenni.

## Követelmények

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `GingerbreadWorkshopGUI`.
- Egyetlen Form, `FrmGingerbreadWorkshop` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

## A felület vázlata

![A Mézeskalács-műhely ablakának vázlata a vezérlők helyével](images/gingerbread-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Nap:*, *Sült (db):*, *Elkelt (db):*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmGingerbreadWorkshop` | Form | Text: `Mézeskalács-műhely`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `cmbDay` | ComboBox | DropDownStyle: `DropDownList` |
| `nudBaked`, `nudSold` | NumericUpDown | Minimum: `0`; Maximum: `500`; Value: `0` |
| `btnAdd` | Button | Text: `Hozzáadás` |
| `lblError` | Label | üres szöveg; ForeColor: `Red` |
| `lstDays` | ListBox |  |
| `lblStock` | Label | Text: `Készlet: 0 db`; félkövér betűvel (Font → Bold: `True`) |
| `lblTotals` | Label | Text: `Összesen sült: 0 db, elkelt: 0 db` |

> **Új elem: ComboBox feltöltése kódból**
>
> ```csharp
> cmbDay.Items.Add(1);        // új elem a lista végére
> cmbDay.SelectedIndex = 0;   // az első elem legyen kiválasztva
> cmbDay.Items.RemoveAt(0);   // az első elem törlése
> ```
>
> - A kiválasztott elem szövegét a `Text`, a helyét (0-tól számolva) a `SelectedIndex` adja meg.
> - Törlés után a többi elem előrébb csúszik: a törölt helyén már a következő áll.
> - Ha a kiválasztott elemet törlöd, a `SelectedIndex` értéke `-1` lesz. Ha előbb szükséged van rá, törlés előtt tedd el egy változóba.

## Feladatok

| # | feladat |
|---|---|
| 1. | Induláskor a program töltse fel a *Nap* listát az 1–24. nappal (ciklussal), és legyen kiválasztva az 1. nap. |
| 2. | A *Hozzáadás* gomb olvassa be a napot és a két darabszámot. Ha mindkét szám 0, a piros feliratban ez jelenjen meg: `Adj meg legalább egy darabszámot!`, és más ne történjen. |
| 3. | Aznap legfeljebb annyi kelhet el, amennyi az előző napról maradt, meg amennyi aznap sült. Ha a felhasználó ennél többet ír be, a hibaszöveg mondja meg, mennyi volt: `Ennyi nem kelhetett el, csak 35 db volt.` Ilyenkor se a lista, se a készlet ne változzon. |
| 4. | Jó adatoknál tűnjön el a hibaszöveg, és a program számolja ki az új készletet. A készletet a Form osztály egyik mezőjében tartsd nyilván. |
| 5. | A nap kerüljön a listába ebben a formában: `1. nap: sült 40, elkelt 25, készlet 15`. |
| 6. | Frissüljön a készlet és az összesítés: `Készlet: 15 db`, `Összesen sült: 40 db, elkelt: 25 db`. |
| 7. | Sikeres hozzáadás után mindkét darabszám legyen újra 0. |
| 8. | A már rögzített és az annál korábbi napok tűnjenek el a *Nap* listából, és a következő nap legyen kiválasztva. Így a napokat csak sorban lehet rögzíteni, de ki lehet hagyni közülük. |
| 9. | Ha elfogytak a napok, a *Hozzáadás* gomb legyen inaktív. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 15 perc · 4–7. feladat 15 perc · 8–9. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | a *Nap* listában 24 elem, kiválasztva az `1` |
| 1. nap, sült `40`, elkelt `25`, *Hozzáadás* | `1. nap: sült 40, elkelt 25, készlet 15`; `Készlet: 15 db`; kiválasztva a `2` |
| 3. nap, sült `20`, elkelt `36`, *Hozzáadás* | piros szöveg: `Ennyi nem kelhetett el, csak 35 db volt.`; a listában egy sor van |
| elkelt `35`, *Hozzáadás* | a hibaszöveg eltűnik; `Készlet: 0 db`; kiválasztva a `4`, a 2. és a 3. nap nincs a listában |
| 4. nap, `0` és `0`, *Hozzáadás* | piros szöveg: `Adj meg legalább egy darabszámot!` |
| 6. nap, sült `55`, elkelt `12`, *Hozzáadás* | `Készlet: 43 db`; `Összesen sült: 115 db, elkelt: 72 db`; kiválasztva a `7` |
| 24. nap, sült `0`, elkelt `43`, *Hozzáadás* | `Készlet: 0 db`; a *Nap* lista üres, a gomb inaktív |

A program a 6. nap rögzítése után így néz ki:

![A Mézeskalács-műhely ablaka három rögzített nap után](images/gingerbread-sample.svg)

## Továbbfejlesztési lehetőségek

- Írd ki, melyik napon kelt el a legtöbb.
- Legyen beállítható az egységár, és a program írja ki a bevételt is.
- Ha a készlet 10 darab alá csökken, a felirat legyen piros.

## Forrás

Az ötlet a 2021. májusi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2021tavasz_kozep/k_infoism_21maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
