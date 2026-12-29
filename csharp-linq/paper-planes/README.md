# Papírrepülő-verseny

**Középhaladó feladat: soronként öt mérés beolvasása tömbbe, a három legjobb összege számított tulajdonságként, százalék, szűrt csoportosítás és eredménylista fájlba.** Ajánlott idő: 75 perc.

A papírrepülő-versenyen minden gépet ötször dobnak el, és minden repülés hosszát megmérik. Az eredménybe csak a **három leghosszabb** repülés számít bele, ezek összege dönti el a sorrendet. Az érvénytelen dobás (ha a gép a falnak vagy a közönségnek repül) 0 méter. Írj programot, amely kiszámolja a végeredményt!

## A forrásfájl

A [`flights.csv`](flights.csv) pontosvesszővel (`;`) tagolt, `UTF-8` kódolású állomány. Az első sora a fejléc. Az eleje:

```csv
Gep;Csapat;Kategoria;Dobas1_m;Dobas2_m;Dobas3_m;Dobas4_m;Dobas5_m
Ezüst Nyíl;Szárnypróba;nyíl;31.4;28.9;0.0;33.7;30.2
Pilleszárny;Papírcsárda;siklórepülő;18.6;22.3;24.1;19.5;21.8
Csavarhúzó;Hajtogatók;műrepülő;12.4;9.8;14.9;11.1;0.0
```

| oszlop | jelentése | típus |
|---|---|---|
| `Gep` | a papírrepülő neve | szöveg |
| `Csapat` | a csapat neve | szöveg |
| `Kategoria` | `nyíl`, `siklórepülő` vagy `műrepülő` | szöveg |
| `Dobas1_m` … `Dobas5_m` | az öt repülés hossza méterben, **a tizedesjel pont**; az érvénytelen dobás `0.0` | valós szám |

## Követelmények

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `PaperPlanesCLI`.
- Saját osztály `Plane` néven, külön fájlban (`Plane.cs`), angol nevű tulajdonságokkal. A **konstruktora a fájl egy sorát kapja**, és az darabolja fel. Az öt dobás egyetlen `double[]` típusú tulajdonság legyen.
- A forrásfájl a projekt **`data` mappájában** legyen, és a program onnan, **relatív útvonallal** olvassa. Az új fájl is ide kerüljön.
- A lekérdezéseket **LINQ metódusokkal** készítsd el. Minden kiírás a feladat sorszámával kezdődjön.

## Feladatok

| # | feladat |
|---|---|
| 0. | Készítsd el a `Plane` osztályt! Legyen benne egy számított, csak olvasható `Result` tulajdonság: a három leghosszabb repülés összege. A `ToString()` felülírása (`override`) minden adatot írjon ki, az eredményt is. Olvasd be a fájlt egy `List<Plane>` listába! |
| 1. | Hány gépet neveztek? |
| 2. | A gépek hány százaléka `nyíl` kategóriájú? Egy tizedesjegyre kerekítve írd ki! |
| 3. | Hány olyan gép van, amelyiknek volt érvénytelen dobása? |
| 4. | Melyik gép győzött? Írd ki minden adatát! |
| 5. | Kérd be egy csapat nevét, és írd ki a gépeit és az eredményüket, a legjobbal kezdve! Ha nincs ilyen csapat, azt írd ki! |
| 6. | Mely csapatok neveztek **kettőnél több** géppel? Írd ki a nevüket és a gépeik számát, a csapatok neve szerint ábécérendben! |
| 7. | Mentsd el a végeredményt a `results.txt` fájlba, soronként `gép;eredmény` alakban, a győztessel kezdve! |
| \* | Szorgalmi: írd ki kategóriánként a legjobb gépet és az eredményét! |

## Segítség

- A pontos tizedesjelhez: `double.Parse(szöveg, CultureInfo.InvariantCulture)`, a fájl elején `using System.Globalization;`. Magyar beállítású gépen enélkül hibát kapsz.
- A tömbön is működnek a LINQ metódusai: rendezd csökkenő sorrendbe (`OrderDescending`), vedd az első hármat (`Take(3)`), és add össze őket (`Sum`).
- Van-e a tömbben egy adott érték: `Contains`.

## Minta a kimenethez

Az 5. feladatnál a `Fellegvár` csapatot írtuk be:

```plaintext
1. feladat: Nevezett gépek: 18
2. feladat: A nyíl típusú gépek aránya: 33,3%
3. feladat: Érvénytelen dobása 10 gépnek volt.
4. feladat: A győztes:
	Villámcsapás (Hajtogatók, nyíl), dobások: 35,8; 0,0; 0,0; 34,1; 32,6, eredmény: 102,5 m
5. feladat: Melyik csapat érdekel? Fellegvár
	Felhőjáró: 100,7 m
	Lebegő: 79,3 m
	Szitakötő: 47,2 m
	Hullámlovas: 41,1 m
6. feladat: Csapatok kettőnél több géppel:
	Fellegvár: 4 gép
	Hajtogatók: 3 gép
	Papírcsárda: 3 gép
	Szárnypróba: 4 gép
7. feladat: Az eredménylista a results.txt fájlba került.
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. A `results.txt` 18 sorból áll, az első sora `Villámcsapás;102,5`, az utolsó `Bukfenc;34,2`.

## Forrás

Az ötlet a 2018. májusi középszintű informatika ismeretek érettségi 2. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2018tavasz_kozep/k_infoism_18maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
