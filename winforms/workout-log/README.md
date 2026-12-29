# Edzésnapló

**Kezdő Windows Forms-feladat: vezérlők és beállításaik, eseménykezelés, a beírt adat ellenőrzése és összegzés egy mezőben.** Ajánlott idő: 45 perc.

Az edződ azt kérte, hogy a héten minél többet mozogj, és jegyezd fel, mit csináltál. Papírra írni unalmas, ezért készíts egy kis ablakos programot: beírod, mit sportoltál és hány percig, a program összeadja a perceket, és megmutatja, megvan-e a heti célod.

**Cél:** a program egyetlen ablakból (Formból) áll. Rögzíti az edzéseket, megszámolja és összeadja őket, és összeveti az összeget a heti céloddal. A feladat a Windows Forms alapjait gyakoroltatja: vezérlők és beállításaik, események, mező a Form osztályban, hibaüzenet, egész szám beolvasása és publikus GitHub-repó.

## Követelmények

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `WorkoutLogGUI`.
- Egyetlen Form, `FrmWorkoutLog` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

## A felület vázlata

![Az Edzésnapló ablakának vázlata a vezérlők helyével](images/workout-sketch.svg)

## Vezérlők

A vezérlők nevei csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Mozgásforma:*, *Időtartam (perc):*, *Heti cél (perc):*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmWorkoutLog` | Form | Text: `Edzésnapló`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtActivity` | TextBox | PlaceholderText: `pl. futás` |
| `nudMinutes` | NumericUpDown | Minimum: `5`; Maximum: `300`; Increment: `5`; Value: `30` |
| `btnAdd` | Button | Text: `Hozzáadás` |
| `lstWorkouts` | ListBox | |
| `lblCount` | Label | Text: `Edzések száma: 0` |
| `lblTotal` | Label | Text: `Összesen: 0 perc`; félkövér betűvel (Font → Bold: `True`) |
| `txtGoal` | TextBox | |
| `btnCheck` | Button | Text: `Ellenőrzés` |
| `lblResult` | Label | Text: `Még nincs ellenőrizve.` |
| `btnExit` | Button | Text: `Kilépés` |

## Feladatok

| # | feladat |
|---|---|
| 1. | A *Kilépés* gombra a program záródjon be. |
| 2. | A *Hozzáadás* gombra az edzés kerüljön a listába ebben a formában: `futás – 30 perc`. |
| 3. | Ha a mozgásforma mező üres, a *Hozzáadás* ne vegyen fel semmit, hanem jelenjen meg egy hibaüzenet (MessageBox, hiba ikonnal). |
| 4. | Sikeres hozzáadás után a mozgásforma mező ürüljön ki, és a kurzor kerüljön vissza bele. |
| 5. | Minden hozzáadás után frissüljön a darabszám: `Edzések száma: 3`. |
| 6. | A program tartsa nyilván az összes percet (mező a Form osztályban), és minden hozzáadás után írja ki: `Összesen: 95 perc`. |
| 7. | Ha az összes perc eléri a 150-et, a felirat legyen zöld. |
| 8. | Az *Ellenőrzés* gomb olvassa be a heti célt. Ha a beírt szöveg nem egész szám, jelenjen meg hibaüzenet, és utána a hibás szöveg legyen kijelölve a mezőben. Különben írja ki, mennyi hiányzik még (`Még 55 perc hiányzik.`), vagy ha az összes perc már eléri a célt, azt, hogy `Megvan a heti cél!` |
| 9. | A solution kerüljön fel egy GitHub-repóba: amikor a felület kész, töltsd fel; amikor a kód is kész, commitold és pushold újra. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · GitHub-repó 5 perc · 1–5. feladat 10 perc · 6–8. feladat 10 perc · commit és push 5 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| üres mozgásformával *Hozzáadás* | hibaüzenet, a lista üres marad |
| `futás`, 30 perc, *Hozzáadás* | `futás – 30 perc` a listában, `Edzések száma: 1`, `Összesen: 30 perc`, a mező üres, benne a kurzor |
| `úszás`, 45 perc; `jóga`, 20 perc | `Edzések száma: 3`, `Összesen: 95 perc`, fekete betűvel |
| heti cél: `150`, *Ellenőrzés* | `Még 55 perc hiányzik.` |
| heti cél: `sok`, *Ellenőrzés* | hibaüzenet, a `sok` szöveg kijelölve |
| `kerékpár`, 60 perc | `Összesen: 155 perc` **zöld** betűvel |
| heti cél: `150`, *Ellenőrzés* | `Megvan a heti cél!` |
| *Kilépés* | a program bezárul |

Három edzés és egy ellenőrzés után a program így néz ki:

![Az Edzésnapló ablaka három edzés és egy ellenőrzés után](images/workout-sample.svg)

## Továbbfejlesztési lehetőségek

- Az *Ellenőrzés* eredménye legyen zöld, ha megvan a cél, és piros, ha még hiányzik valamennyi.
- Sikeres hozzáadás után az időtartam álljon vissza 30 percre.
- Legyen egy *Új hét* gomb, amely Igen/Nem gombokkal rákérdez, valóban törölje-e az edzéseket (`MessageBoxButtons.YesNo`). Igen esetén ürüljön ki a lista, és minden felirat álljon vissza a kezdő szövegre.
