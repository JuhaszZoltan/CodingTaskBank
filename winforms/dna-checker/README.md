# DNS-ellenőrző

**Alapvizsga-szintű Windows Forms-feladat: szöveg ellenőrzése gépelés közben, gomb engedélyezése és tiltása, betűk megszámolása ciklussal.** Ajánlott idő: 60 perc.

A DNS-t négy betűvel írjuk le: A, C, G és T. Egy laborban a rövid, 12 betűs szeleteket kézzel gépelik be, és könnyű egy betűt kihagyni vagy mellényúlni. Készíts programot, amely már gépelés közben jelzi a hibát, és csak a szabályos szeletet engedi felvenni.

**Cél:** a program egyetlen ablakból (Formból) áll. Minden leütés után ellenőrzi a beírt szöveget, a jó szeleteket listába gyűjti, és mindegyikhez kiszámolja a G és C betűk arányát.

## Követelmények

- **.NET 10** Windows Forms projekt (*Windows Forms App* sablon, **nem** *.NET Framework*), a neve `DnaCheckerGUI`.
- Egyetlen Form, `FrmDnaChecker` néven. Minden vezérlő nevében ott legyen a típusára utaló előtag.
- Az eseményekre a Form konstruktorában iratkozz fel (`+=`).

## A felület vázlata

![A DNS-ellenőrző ablakának vázlata a vezérlők helyével](images/dna-checker-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló előtag viszont kötelező. A csak feliratként szolgáló Labeleket (*DNS-szelet:*, *Felvett szeletek:*) nem kell elnevezni.

| példanév | típus | beállítás |
|---|---|---|
| `FrmDnaChecker` | Form | Text: `DNS-ellenőrző`; FormBorderStyle: `FixedSingle`; MaximizeBox: `False` |
| `txtSequence` | TextBox | CharacterCasing: `Upper` |
| `btnAdd` | Button | Text: `Felvétel`; Enabled: `False` |
| `chkLength` | CheckBox | Text: `A hossz nem 12 betű (0)`; Checked: `True`; AutoCheck: `False` |
| `chkLetters` | CheckBox | Text: `Hibás betű van benne ()`; AutoCheck: `False` |
| `lstSamples` | ListBox |  |
| `lblCount` | Label | Text: `Szeletek száma: 0` |

> **Új elem: TextChanged és AutoCheck**
>
> - A TextBox `TextChanged` eseménye minden változáskor lefut: gépeléskor, törléskor és akkor is, ha a `Text` értékét a kód állítja be.
> - Ha egy CheckBox `AutoCheck` tulajdonsága `False`, kattintásra nem változik, csak a kód állíthatja a `Checked` értékét. Így visszajelzésre használható.
> - A `CharacterCasing = Upper` beállítás a beírt kisbetűket nagybetűvé alakítja, ezzel a kódban nem kell foglalkoznod.
>
> A szöveg betűit `foreach` ciklussal járhatod be, a változó típusa `char`:
>
> ```csharp
> foreach (char letter in txtSequence.Text)
> {
>     if (letter == 'A') { /* ... */ }
> }
> ```

## Feladatok

| # | feladat |
|---|---|
| 1. | A szövegmező minden változásakor a program ellenőrizze a hosszt. Az első jelölőnégyzet legyen bejelölve, ha a szöveg nem 12 betűs, és zárójelben mindig mutassa az aktuális hosszt: `A hossz nem 12 betű (6)`. |
| 2. | Ugyanekkor gyűjtse ki azokat a betűket, amelyek nem A, C, G vagy T. A második jelölőnégyzet legyen bejelölve, ha van ilyen, és zárójelben sorolja fel őket: `Hibás betű van benne (XB)`. |
| 3. | A *Felvétel* gomb csak akkor legyen aktív, ha egyik jelölőnégyzet sincs bejelölve. |
| 4. | A *Felvétel* gomb számolja meg a szeletben a G és a C betűket, és számítsa ki, hány százalékát adják a 12 betűnek. |
| 5. | A szelet kerüljön a listába egészre kerekített százalékkal, ebben a formában: `GGCATCCGTAGC, GC-arány: 67%`. (A kerekítést a szövegen belül a `{percent:F0}` végzi el.) |
| 6. | Frissüljön a darabszám: `Szeletek száma: 3`. |
| 7. | Felvétel után a szövegmező ürüljön ki, és a kurzor kerüljön vissza bele. A két jelölőnégyzet és a gomb álljon vissza a kezdő állapotba. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1. feladat 10 perc · 2–3. feladat 15 perc · 4–5. feladat 15 perc · 6–7. feladat 5 perc.

## Ellenőrizd

A lépéseket egymás után, egy futtatásban végezd.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| indítás | az első jelölőnégyzet bejelölve, `(0)`; a gomb inaktív |
| rákattintasz egy jelölőnégyzetre | nem változik |
| `acgtacgtacgt` | nagybetűvel jelenik meg; egyik jelölőnégyzet sincs bejelölve, a gomb aktív |
| *Felvétel* | `ACGTACGTACGT, GC-arány: 50%`; `Szeletek száma: 1`; a mező üres, a gomb újra inaktív |
| `ACXTTBGGATTA` | `A hossz nem 12 betű (12)` bejelölés nélkül, `Hibás betű van benne (XB)` bejelölve; a gomb inaktív |
| `TTATGCATTAAC`, *Felvétel* | `TTATGCATTAAC, GC-arány: 25%` |
| `GGCATCCGTAGC`, *Felvétel* | `GGCATCCGTAGC, GC-arány: 67%`; `Szeletek száma: 3` |
| `ACXTTBG` | mindkét jelölőnégyzet bejelölve: `(7)` és `(XB)` |

A három felvett szelet után, egy hibás szöveg beírása közben a program így néz ki:

![A DNS-ellenőrző ablaka három felvett szelettel és egy hibás szöveggel](images/dna-checker-sample.svg)

## Továbbfejlesztési lehetőségek

- Minden hibás betű csak egyszer szerepeljen a felsorolásban.
- Ugyanazt a szeletet ne lehessen kétszer felvenni.
- Egy gomb írja ki a beírt szelet párját: az A párja T, a C párja G, és fordítva.

## Forrás

Az ötlet a 2020. októberi középszintű informatikai ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
