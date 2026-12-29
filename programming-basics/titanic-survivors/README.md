# A Titanic utasai

**Alapvizsga-szintű feladat valódi történelmi adatokkal: összegzés, százalék, minimumkeresés, keresés bekért adatra és fájlba írás.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A Titanic 1912. április 15-én süllyedt el. A katasztrófát egy brit bizottság vizsgálta ki, és a jelentésében osztályonként és csoportonként közölte, hányan utaztak a hajón, és hányan menekültek meg. Írj programot, amely ezekből az adatokból válaszol a kérdésekre!

## A forrásfájl

A [`titanic.csv`](titanic.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc, utána minden sor egy csoport. Az első pár sor:

```csv
osztaly;csoport;utazott;megmenekult
1. osztály;férfi;175;57
1. osztály;nő;144;140
```

| oszlop | jelentése | típus |
|---|---|---|
| `osztaly` | `1. osztály`, `2. osztály`, `3. osztály` vagy `személyzet` | szöveg |
| `csoport` | az utasoknál `férfi`, `nő`, `fiú`, `lány`; a személyzetnél a munkaterület | szöveg |
| `utazott` | hányan voltak a hajón | egész szám, mindig nagyobb 0-nál |
| `megmenekult` | közülük hányan menekültek meg | egész szám |

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `titanic_survivors.py`. Mentsd a `titanic.csv` mellé, ugyanabba a mappába. A program az adatfájlt a nevével, útvonal nélkül nyissa meg.
- Saját osztály `Group` néven, angol nevű attribútumokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt `with open(...)` blokkban, `encoding="utf-8"` megadásával olvasd be egy objektumlistába. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg. A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `TitanicSurvivorsCLI`.
- A `titanic.csv` a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. A program által írt fájl is ide kerüljön.
- Saját osztály `Group` néven, külön fájlban (`Group.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. A számokat számként tárold.
- A fájlt egy objektumlistába (`List<Group>`) olvasd be. A fejlécet hagyd ki.
- Az összegzést, a keresést és a kiválogatást saját ciklussal írd meg, LINQ nélkül.
- Minden kiírás a feladat sorszámával kezdődjön. A program más adatokkal is helyes választ adjon.
- A mintában tizedespont van; magyar Windowson nálad a képernyőn és a fájlban is vessző jelenik meg, ez így jó.

## Feladatok

| # | feladat |
|---|---|
| 1. | Hány csoport adatait tartalmazza a fájl? |
| 2. | Összesen hányan utaztak a hajón, hányan menekültek meg, és ez hány százalék? A százalékot egy tizedesjegyre írd ki! |
| 3. | Hány gyerek (`fiú` és `lány` együtt) utazott a hajón, és közülük hányan menekültek meg? |
| 4. | Írj az osztályba `saved_percent() -> float` (C#-ban: `double SavedPercent()`) metódust, amely megadja, hogy a csoport hány százaléka menekült meg! Melyik csoportban volt ez az arány a legkisebb? Írd ki az osztályt, a csoportot és az arányt egy tizedesjegyre! |
| 5. | Melyek azok a csoportok, amelyekből **mindenki** megmenekült? Írd ki a létszámukat is! |
| 6. | Kérj be egy osztályt, és írd ki a csoportjait: a nevüket, a létszámukat és a megmenekültek számát! A kis- és a nagybetű ne számítson. Ha nincs ilyen osztály, írd ki: `Nincs ilyen osztály.` |
| 7. | Írd a `low_survival.txt` fájlba azokat a csoportokat, amelyekben a megmenekültek aránya **kisebb** a 2. feladatban kapott aránynál! Egy sor: `osztály;csoport;arány`, az arány egy tizedesjegyre. A képernyőre írd ki, hány sor került a fájlba! |

## Minta a kimenethez

```plaintext
1. feladat: A csoportok száma: 15
2. feladat: A hajón 2201 ember utazott,
    711 menekült meg (32.3%).
3. feladat: 109 gyerek utazott, 57 menekült meg.
4. feladat: A legkisebb arányban megmenekült csoport:
    2. osztály, férfi: 8.3%
5. feladat: Mindenki megmenekült:
    1. osztály, fiú (5 fő)
    1. osztály, lány (1 fő)
    2. osztály, fiú (11 fő)
    2. osztály, lány (13 fő)
6. feladat: Osztály: «3. osztály»
    férfi: 462 fő, megmenekült: 75
    nő: 165 fő, megmenekült: 76
    fiú: 48 fő, megmenekült: 13
    lány: 31 fő, megmenekült: 14
7. feladat: 5 sor került a low_survival.txt fájlba.
```

A `«…»` közötti részt a felhasználó gépelte be. A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

A `low_survival.txt` tartalma:

```plaintext
2. osztály;férfi;8.3
3. osztály;férfi;16.2
3. osztály;fiú;27.1
személyzet;gépház;22.2
személyzet;kiszolgálás;19.6
```

## Ellenőrizd

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| a 6. feladatnál ezt írod be: `SZEMÉLYZET` | három csoport: fedélzet, gépház, kiszolgálás |
| a 6. feladatnál ezt írod be: `4. osztály` | `Nincs ilyen osztály.` |
| kétszer egymás után futtatod a programot | a `low_survival.txt` ugyanúgy öt sorból áll, nem tízből |

## Forrás

Az ötlet a 2016. májusi középszintű informatikai alapismeretek érettségi 4.A feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2016tavasz_kozep/k_infoism_16maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.

Az adatok a brit vizsgálóbizottság 1912-es jelentéséből valók: [a megmenekültek száma](https://www.titanicinquiry.org/BOTInq/BOTReport/botRepSaved.php) (angolul). A későbbi kutatások néhány számot pontosítottak.
