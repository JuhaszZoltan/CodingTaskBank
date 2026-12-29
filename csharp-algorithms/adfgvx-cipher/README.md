# ADFGVX-titkosírás

**Vizsgaszintű feladat: egy félkész titkosító osztály befejezése lépésről lépésre, kétdimenziós kódtáblával.** Ajánlott idő: 75 perc.

Az első világháborúban a német hadsereg olyan titkosírást használt, amelynek az üzenetei csak hatféle betűből álltak: `A`, `D`, `F`, `G`, `V`, `X`. Azért ezt a hatot választották, mert morzejelekkel ezeket a legnehezebb összetéveszteni. Egy francia tiszt, Georges Painvin mégis megfejtette. Kapsz egy félkész osztályt: a legbonyolultabb lépés már megvan benne, a többit te írod meg.

## Hogyan működik?

Példa a `HOLD` kulccsal és a `szeretem a csokit` üzenettel.

**1. Előkészítés.** A szóközök kimaradnak, a végére pedig annyi `x` kerül, hogy a hossz osztható legyen a kulcs hosszával: `szeretemacsokitx` (16 betű, a kulcs 4).

**2. Csere betűpárokra.** Minden karakternek megkeressük a helyét a 6×6-os kódtáblában. A betűpár első tagja a sor, a második az oszlop jele:

|   | A | D | F | G | V | X |
|---|---|---|---|---|---|---|
| **A** | 7 | l | e | 2 | u | a |
| **D** | n | 4 | o | i | z | 9 |
| **F** | f | p | b | g | j | d |
| **G** | 0 | h | r | q | y | 6 |
| **V** | c | s | 1 | m | v | x |
| **X** | 5 | t | 8 | k | w | 3 |

Az `s` a `V` sorban és a `D` oszlopban van, a párja tehát `VD`. Az egész üzenet: `VDDVAFGFAFXDAFVGAXVAVDDFXGDGXDVX`.

**3. Keverés.** A betűpárok sorát a kulcs alá írjuk, soronként annyi betűt, ahány betűs a kulcs. Ezután oszloponként olvassuk ki, a kulcs betűinek **ábécérendjében**: előbb a `D`, aztán a `H`, az `L`, végül az `O` alatti oszlopot.

| H | O | L | D |
|---|---|---|---|
| V | D | D | V |
| A | F | G | F |
| A | F | X | D |
| … | … | … | … |

A kész üzenet: `VFDGAFGXVAAAAVXXDGXVVDDVDFFFXDGD`.

## A forrásfájlok

| fájl | tartalma |
|---|---|
| [`code-table.txt`](code-table.txt) | a kódtábla: hat sor, soronként hat karakter; az angol kisbetűk és a számjegyek, mindegyik egyszer |
| [`AdfgvxCipher.cs`](AdfgvxCipher.cs) | a félkész osztály: a konstruktor és az `Encoded()` metódus kész, a másik három metódus most üres szöveget ad vissza |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `AdfgvxCLI`.
- Az `AdfgvxCipher.cs` fájlt vedd fel a projektbe, és egészítsd ki. A kész metódusokat ne módosítsd.
- A `code-table.txt` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Vedd fel a projektbe a félkész osztályt, és olvasd végig! Keresd meg, mit csinál a konstruktor, és melyik metódus melyik lépésért felel. |
| 1. | Kérd be a kulcsot és az üzenetet! A kulcsot alakítsd nagybetűssé, az üzenetet kisbetűssé. Ha a felhasználó csak Entert nyom, a kulcs legyen `HOLD`, az üzenet `szeretem a csokit`. Ezután hozz létre egy `AdfgvxCipher` példányt. |
| 2. | Írd meg a `PreparedMessage()` metódust (1. lépés), és írd ki az eredményét! |
| 3. | Írd meg a `PairOf()` metódust, amely egy karakter betűpárját adja vissza! Próbaként írd ki az `s` és az `x` betűpárját. |
| 4. | Írd meg a `Substituted()` metódust (2. lépés), és írd ki az eredményét! |
| 5. | Írd ki a kész, titkosított üzenetet az `Encoded()` metódussal! |
| \* | Szorgalmi: írj metódust `Decode` néven, amely egy titkosított üzenetet visszafejt! A keverést kell visszafelé elvégezned, utána a betűpárokból visszakeresni a karaktereket. |

A kulcs csak az angol ábécé betűiből állhat, és nem ismétlődhet benne betű. Az üzenetben az angol ábécé betűi, számjegyek és szóközök lehetnek. Ezt a programnak nem kell ellenőriznie.

## Segítség

- **2. feladat:** szóköz nélkül: `Replace(" ", "")`. Az `x`-eket ciklus fűzze hozzá, amíg a hossz és a kulcs hosszának osztási maradéka (`%`) nem nulla.
- **3. feladat:** két egymásba ágyazott ciklus keresi meg a karaktert. Ha a sor és az oszlop indexe megvan, a jelük a `Letters` szöveg azonos sorszámú betűje.
- Ha a kimenet üres, a `Substituted()` valószínűleg még az eredeti `return ""` sorral tér vissza.
- **Szorgalmi:** számold ki, hány sora van a táblázatnak (`encoded.Length / key.Length`), és a kulcs betűin ábécérendben haladva töltsd vissza az oszlopokat.

## Minta a kimenethez

```plaintext
1. feladat:
	A kulcs [HOLD]: 
	Az üzenet [szeretem a csokit]: 
2. feladat: Az előkészített üzenet: szeretemacsokitx
3. feladat: s: VD, x: VX
4. feladat: A betűpárok: VDDVAFGFAFXDAFVGAXVAVDDFXGDGXDVX
5. feladat: A titkosított üzenet: VFDGAFGXVAAAAVXXDGXVVDDVDFFFXDGD
Szorgalmi: Visszafejtve: szeretemacsokitx
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Még egy ellenőrzés: a `jedlik` kulccsal az `az igazak orokke elnek` üzenet titkosítva `DAXDADVVXGXFGDGXDDDXAAVVAFAGXAXVGVFGFFXXVXGFFAXX`.

## Forrás

A 2020. októberi emelt szintű informatikai ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_emelt/e_infoism_20okt_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük, a kiadott osztályt korszerűsítettük. A kódtábla az eredeti forráscsomagból való.
