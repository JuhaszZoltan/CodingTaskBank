# Kvízest: a csapatok értékelése

**Kezdő feladat: ismeretlen számú adat bekérése, százalék, átlag, legnagyobb érték és táblázatos kiírás.** Ajánlott idő: 60 perc.

> Pythonban és C#-ban is megoldhatod. A követelmények nyelvenként külön szerepelnek, a feladatokban pedig zárójelben áll, ha valaminek C#-ban más a neve.

A kvízest házigazdája eddig papíron számolta az eredményeket. Írj neki programot: ő beírja a csapatok nevét és pontszámát, a program pedig kiszámolja a százalékokat, kiosztja az érmeket, és kihirdeti a győztest!

Az érmek a százalékos eredménytől függenek:

| eredmény | érem |
|---|---|
| legalább 80% | arany |
| legalább 60% | ezüst |
| legalább 40% | bronz |
| ennél kevesebb | nincs (`–`) |

## Követelmények

### Pythonban

- **Python 3.15**, egyetlen programfájl: `quiz_night.py`.
- Nem tudod előre, hány csapat jön: a neveket és a pontokat két **listában** tárold (`list[str]` és `list[int]`). Ugyanaz az index a két listában ugyanazt a csapatot jelentse.
- A program ne álljon le hibával attól, hogy valaki szám helyett szöveget ír be.
- A lent megnevezett függvényeket pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg.
- A változók, a paraméterek és a visszatérési értékek kapjanak típusjelölést (*type hint*).
- A mintában tizedesvessző van; nálad pont jelenik meg, ez így jó.

### C#-ban

- **.NET 10** konzolos projekt (*Console App* sablon, **nem** *.NET Framework*), a neve `QuizNightCLI`.
- Nem tudod előre, hány csapat jön: a neveket és a pontokat két **listában** tárold (`List<string>` és `List<int>`). Ugyanaz az index a két listában ugyanazt a csapatot jelentse.
- A program ne álljon le hibával attól, hogy valaki szám helyett szöveget ír be.
- A lent megnevezett metódusokat pontosan ezzel a névvel, paraméterekkel és visszatérési típussal írd meg.

## Feladatok

| # | feladat |
|---|---|
| 1. | `read_number(question: str, minimum: int, maximum: int) -> int` (C#-ban: `int ReadNumber(string question, int min, int max)`): addig kér be egész számot, amíg `minimum` (C#-ban: `min`) és `maximum` (C#-ban: `max`) közöttit nem kap (a határok is jók), és azt adja vissza. |
| 2. | Kérd be, hány pontot lehetett elérni (1–1000)! Utána kérd be a csapatok nevét és pontszámát **addig, amíg a név helyén üres sort nem kapsz**! A pontszám 0 és az elérhető pont között lehet. |
| 3. | Ha egyetlen csapat sem indult, írd ki, és mást ne csinálj! |
| 4. | `percent(value: int, maximum: int) -> float` (C#-ban: `double Percent(int value, int max)`): hány százaléka a `value` a `maximum` (C#-ban: `max`) értéknek? |
| 5. | `medal(result: float) -> str` (C#-ban: `string Medal(double percent)`): a százalékhoz tartozó érem neve a fenti táblázat szerint. |
| 6. | Írd ki táblázatban a csapatok nevét, pontszámát, százalékát egy tizedesjegyre kerekítve és az érmét! |
| 7. | Írd ki, hány csapat indult, és mennyi a pontszámok átlaga két tizedesjegyre kerekítve! |
| 8. | Hány arany, ezüst és bronz született, és hány csapat maradt érem nélkül? |
| 9. | Mennyi a legjobb pontszám, és melyik csapat érte el? Ha többen is, **mindegyik nevét** írd ki! |
| \* | Szorgalmi: a táblázat sorai a pontszám szerint csökkenő sorrendben legyenek! |

## Segítség

### Pythonban

- Szövegből szám úgy, hogy hibás adatnál se álljon le a program: előbb kérdezd meg a `text.isdigit()` hívással, hogy csupa számjegy-e, és csak utána jöjjön az `int(text)`.
- Oszlopok igazítása: a `{name:<20}` 20 karakter szélesen, balra igazítva, a `{points:>5}` 5 karakter szélesen, jobbra igazítva ír ki. A kerekítés is mehet mellé: `{result:>9.1f}`.

### C#-ban

- Két egész szám osztása C#-ban egész számot ad: `27 / 45` eredménye 0. Az egyiket alakítsd át: `(double)27 / 45`.
- Oszlopok igazítása: a `{name,-20}` 20 karakter szélesen, balra igazítva, a `{points,5}` 5 karakter szélesen, jobbra igazítva ír ki. A kerekítés is mehet mellé: `{percent,9:0.0}`.

## Minta a kimenethez

```plaintext
Hány pontot lehet elérni? 45

Csapat neve (üres sor: vége): Bitfaragók
Bitfaragók pontszáma: 38
Csapat neve (üres sor: vége): Kék Bolygó
Kék Bolygó pontszáma: 27
Csapat neve (üres sor: vége): Hétmérföldesek
Hétmérföldesek pontszáma: 52
0 és 45 közötti egész számot kérek!
Hétmérföldesek pontszáma: 24
Csapat neve (üres sor: vége): Lusta Lajhárok
Lusta Lajhárok pontszáma: 17
Csapat neve (üres sor: vége): Csillagvizslák
Csillagvizslák pontszáma: 38
Csapat neve (üres sor: vége): 

Csapat               Pont  Százalék  Érem
Bitfaragók             38     84,4%  arany
Kék Bolygó             27     60,0%  ezüst
Hétmérföldesek         24     53,3%  bronz
Lusta Lajhárok         17     37,8%  –
Csillagvizslák         38     84,4%  arany

Csapatok száma: 5
Átlag: 28,80 pont
Arany: 2, ezüst: 1, bronz: 1, érem nélkül: 1
A legjobb eredmény 38 pont, ezt érte el:
	Bitfaragók
	Csillagvizslák
```

A kimenet formája eltérhet, az adatoknak viszont egyezniük kell. Próbáld ki azt is, mi történik, ha az első csapatnév helyén nyomsz Entert!

## Forrás

Az ötlet a 2011. októberi középszintű informatikai alapismeretek érettségi II. összetevőjének 3. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok2011osz/kozep/k_infoism_11okt_fl.pdf). A szövegét átírtuk, a feladatot egyszerűsítettük és kiegészítettük.
