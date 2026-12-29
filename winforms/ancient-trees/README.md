# Famatuzsálemek

**Alapvizsga-szintű Windows Forms-feladat adatfájllal: beolvasás saját osztályba, keresés azonosító alapján, adat módosítása ellenőrzéssel.** Ajánlott idő: 75 perc.

Egy természetvédő egyesület a környék legöregebb fáit tartja számon. Minden fának van azonosítója, és pár évente újra megmérik a törzs kerületét és a fa magasságát. Készíts programot, amellyel az önkéntesek megkereshetik a fát, és rögzíthetik az új mérést.

**Cél:** a program egyetlen ablakból (Formból) áll. Induláskor beolvassa a fák adatait, azonosító alapján megkeres egy fát, és ellenőrzés után módosítja az adatait. A módosítás csak a memóriában történik, a fájlba nem kell visszaírni.

## Követelmények

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `AncientTreesGUI`.
- Egyetlen Form, `FrmAncientTrees` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

## Az adatfájl

Az [`ancient-trees.csv`](ancient-trees.csv) kitalált fák adatait tartalmazza. UTF-8 kódolású, az első sora fejléc, az elválasztó pontosvessző, minden szám egész. Így kezdődik:

```csv
azonosito;nev;faj;kerulet;magassag
101;Vén Tölgy;kocsányos tölgy;612;24
104;Harangozó fája;nagylevelű hárs;548;21
112;Patakőrző;fehér fűz;431;18
```

| oszlop | tartalom |
|---|---|
| `azonosito` | a fa azonosítója |
| `nev` | a fa neve |
| `faj` | a fa faja |
| `kerulet` | a törzs kerülete cm-ben |
| `magassag` | a fa magassága m-ben |

A fájl a projekt `data` mappájába kerüljön, és a program így hivatkozzon rá:

```csharp
private const string FilePath = @"..\..\..\data\ancient-trees.csv";
```

(A program a `bin\Debug\net10.0-windows` mappából fut, onnan három szinttel feljebb van a projekt mappája.)

## A felület vázlata

![A Famatuzsálemek ablakának vázlata a vezérlők helyével](images/ancient-trees-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*Azonosító:*, *Kerület (cm):*, *Magasság (m):*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmAncientTrees` | Form | Text: `Famatuzsálemek`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `nudId` | NumericUpDown | Minimum: `0`; Maximum: `999` |
| `btnFind` | Button | Text: `Keresés` |
| `lblTree` | Label | Text: `Nincs kiválasztott fa.`; félkövér betűvel (Font → Bold: `True`) |
| `nudGirth` | NumericUpDown | Minimum: `0`; Maximum: `2000` |
| `nudHeight` | NumericUpDown | Minimum: `0`; Maximum: `60` |
| `btnSave` | Button | Text: `Mérés rögzítése`; Enabled: `False` |
| `lblCount` | Label | Text: `Fák száma: 0` |
| `lblThickest` | Label | Text: `Legvastagabb: –` |

> **Tipp: a megtalált fa**
>
> A keresés és a rögzítés két külön gomb, de ugyanarról a fáról szól. A megtalált fát tedd el a Form osztály egyik mezőjébe, amelynek `null` az értéke, ha nincs kiválasztott fa:
>
> ```csharp
> private AncientTree? selected = null;
> ```

## Feladatok

| # | feladat |
|---|---|
| 1. | Készíts `AncientTree` osztályt egy fa adatainak tárolására. |
| 2. | Induláskor (a Form `Load` eseményében) a program olvassa be a fájlt egy listába, és írja ki a fák számát: `Fák száma: 12`. |
| 3. | Írd ki a legnagyobb kerületű fát: `Legvastagabb: Kastélykerti óriás, 655 cm`. Ez külön metódus legyen, mert később újra szükség lesz rá. |
| 4. | A *Keresés* gomb keresse meg a beírt azonosítójú fát. Ha megvan, jelenjen meg a neve és a faja (`Vén Tölgy (kocsányos tölgy)`), a kerülete és a magassága, és a *Mérés rögzítése* gomb legyen aktív. |
| 5. | Ha nincs ilyen azonosító, jelenjen meg hibaüzenet (MessageBox, hiba ikonnal), és a felület álljon vissza a kezdő állapotba: minden szám 0, `Nincs kiválasztott fa.`, a *Mérés rögzítése* gomb inaktív. |
| 6. | A *Mérés rögzítése* gomb ellenőrizze a kerületet: a törzs nem lehet vékonyabb, mint a legutóbbi méréskor. Ha mégis, jelenjen meg hibaüzenet a korábbi értékkel, és a mezőbe is az kerüljön vissza. (A magasság csökkenhet, például egy vihar után.) |
| 7. | Jó adatnál módosuljon a fa kerülete és magassága a listában, és frissüljön a legvastagabb fa. |
| 8. | Sikeres rögzítés után a felület álljon vissza a kezdő állapotba. |

**Időbeosztás (javaslat):** projekt, adatfájl és felület 20 perc · 1–3. feladat 25 perc · 4–5. feladat 15 perc · 6–8. feladat 15 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd. Az utolsó sorhoz indítsd újra a programot.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | `Fák száma: 12`; `Legvastagabb: Kastélykerti óriás, 655 cm`; a *Mérés rögzítése* gomb inaktív |
| `101`, *Keresés* | `Vén Tölgy (kocsányos tölgy)`, 612 cm, 24 m; a gomb aktív |
| kerület `600`, *Mérés rögzítése* | hibaüzenet, benne a 612 cm; a mezőben újra `612` |
| kerület `660`, magasság `23`, *Mérés rögzítése* | `Legvastagabb: Vén Tölgy, 660 cm`; a felület a kezdő állapotban |
| `101`, *Keresés* | 660 cm és 23 m |
| `999`, *Keresés* | hibaüzenet, utána a kezdő állapot; a legvastagabb fa nem változik |
| kilépsz, és újra elindítod | újra `Legvastagabb: Kastélykerti óriás, 655 cm` |

Az első sikeres keresés után a program így néz ki:

![A Famatuzsálemek ablaka egy megtalált fa adataival](images/ancient-trees-sample.svg)

## Továbbfejlesztési lehetőségek

- Kilépéskor a program írja vissza az adatokat a fájlba, fejléccel együtt.
- Írd ki, hány fát mértek újra a program indítása óta.
- Legyen egy lista a fák nevével, és egy névre kattintva is lehessen választani.

## Forrás

Az ötlet a 2024. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
