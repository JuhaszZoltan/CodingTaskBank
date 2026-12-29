# Egy webszerver naplója

**Vizsgaszintű feladat: valódi naplófájl feldolgozása többféle elválasztóval, hiányzó értékkel és angol dátummal, saját osztállyal és csoportosítással.** Ajánlott idő: 75 perc.

A webszerverek minden kérést egy sorban naplóznak: ki kérte, mikor, mit, és mi lett a válasz. A NASA floridai űrközpontja nyilvánossá tette a webszerverének 1995 nyarán készült naplóját, ez a fájl egyetlen nap, **1995. július 20.** képekre vonatkozó kéréseiből válogat. Éppen a Discovery űrsikló STS-70 jelű küldetése zajlott, a képei a legkeresettebbek között voltak. Írj programot, amely kiszámolja a nap statisztikáit!

## A forrásfájl

Az [`access-log.txt`](access-log.txt) `UTF-8` kódolású, minden sora egy kérés, fejléce nincs. Az eleje:

```plaintext
rn3.swc.com*20/Jul/1995:00:02:14*GET /history/apollo/apollo-13/apollo-13-patch.jpg*200 90112
ts700-609.singnet.com.sg*20/Jul/1995:00:03:31*GET /history/apollo/images/little-joe.jpg*404 -
cannon-d225.sierra.net*20/Jul/1995:00:04:52*GET /shuttle/missions/sts-70/images/KSC-95EC-1018.jpg*200 50896
pm151.smartlink.net*20/Jul/1995:00:06:30*GET /shuttle/missions/sts-70/images/DSC-95EC-0001.jpg*200 513911
```

Az első három adat után csillag (`*`) áll, **az utolsó kettőt viszont szóköz választja el**:

| adat | jelentése | példa |
|---|---|---|
| ügyfél | a kérő gép **domainneve**, vagy ha azt nem sikerült megtudni, az **IP-címe** | `rn3.swc.com`, `205.164.88.195` |
| időpont | `nap/hónap/év:óra:perc:másodperc`, a hónap angol rövidítéssel | `20/Jul/1995:00:02:14` |
| kérés | a HTTP-metódus és a kért kép útvonala, szóközzel elválasztva | `GET /images/small.jpg` |
| állapotkód | a válasz háromjegyű kódja: 200 sikerült, 304 nem változott, 404 nincs ilyen fájl | `200` |
| méret | az elküldött válasz mérete bájtban, vagy `-`, ha a szerver nem küldött adatot | `90112`, `-` |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `WebServerLogCLI`.
- Saját osztály `LogEntry` néven, külön fájlban (`LogEntry.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**. Az időpont `DateTime`, az állapotkód és a méret `int` legyen; a `-` jelű méret értéke 0.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa.
- Minden kiírás a feladat sorszámával kezdődjön, és a program más, ugyanilyen szerkezetű fájllal is működjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `LogEntry` osztályt, és olvasd be a fájlt egy `List<LogEntry>` listába! |
| 1. | Hány kérést kapott a szerver? |
| 2. | Hány bájtot küldött el összesen? |
| 3. | A kérések hány százaléka érkezett olyan ügyféltől, amelynek a **domainneve** ismert? Két tizedesjegyre kerekítve írd ki! |
| 4. | Melyik állapotkód hányszor fordult elő? Darabszám szerint csökkenő sorrendben írd ki! |
| 5. | A nap melyik órájában érkezett a legtöbb kérés, és mennyi? |
| 6. | Melyik volt az öt legtöbbször kért kép? A fájlnevet és a kérések számát írd ki, csökkenő sorrendben, egyenlő darabszámnál az útvonal szerint ábécérendben! |
| 7. | Melyik volt a legnagyobb elküldött kép, és hány bájt? |
| \* | Szorgalmi: melyik képet kérték hiába (`404`)? Írd ki az útvonalát, a kérések számát és időpontját! Egy ilyen lista a weboldal gazdájának azt mutatja meg, hol van hibás hivatkozás. |

## Segítség

- **Dátum:** az angol hónapnév miatt a `DateTime.Parse()` nem elég. Add meg a formát és a kultúrát: `DateTime.ParseExact(szöveg, "dd/MMM/yyyy:HH:mm:ss", CultureInfo.InvariantCulture)`. A `CultureInfo` a `System.Globalization` névtérben van.
- **Domainnév vagy IP-cím?** Az IP-cím utolsó karaktere számjegy, a domainnévé betű. Az utolsó karakter: `szöveg[^1]`.
- Az útvonalból a fájlnév az utolsó `/` utáni rész.
- A 4., 5. és 6. feladat is `GroupBy()`, csak mindig más tulajdonság szerint. A 6. feladatban az **útvonal** szerint csoportosíts, ne a fájlnév szerint, mert két mappában lehet azonos nevű kép.

## Minta a kimenethez

```plaintext
1. feladat: Kérések száma: 1636
2. feladat: A válaszok összes mérete: 160 342 345 bájt
3. feladat: Domainnévvel érkezett: 69,74%
4. feladat: Állapotkódok:
	200: 1558 kérés
	304: 73 kérés
	404: 5 kérés
5. feladat: A legforgalmasabb óra: 15 és 16 óra között, 163 kérés
6. feladat: Az öt leggyakrabban kért kép:
	DSC-95EC-0001.jpg: 56 kérés
	KSC-95EC-1012.jpg: 46 kérés
	apollo-13-patch.jpg: 43 kérés
	KSC-95EC-1018.jpg: 41 kérés
	KSC-95EC-1020.jpg: 41 kérés
7. feladat: A legnagyobb elküldött kép:
	k95p0264.jpg, 624 036 bájt
Szorgalmi: Hiányzó képek:
	/history/apollo/images/little-joe.jpg: 5 kérés (00:03:31, 05:27:57, 05:28:03, 16:12:52, 16:12:58)
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell.

## Forrás

A 2019. májusi emelt szintű informatika ismeretek érettségi 2. feladatának átdolgozott változata (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_emelt/e_infoism_19maj_fl.pdf). A szöveget átfogalmaztuk, a kérdéseket kiegészítettük. A napló az eredeti forráscsomagból való, eredetileg az Internet Traffic Archive NASA-HTTP gyűjteményéből származik.
