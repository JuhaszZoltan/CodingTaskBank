# Útipénz

**Középhaladó mobilos feladat: adat lekérése webes szolgáltatásból, átváltás, hibakezelés, mentett árfolyam.** Ajánlott idő: 75 perc.

Külföldön egy limonádé 4 euró, egy múzeumjegy 60 zloty. Sok ez vagy kevés? Készíts átváltót, amely a legfrissebb árfolyammal forintra számolja az árakat, és akkor is használható, ha a hegyekben nincs térerő.

**Cél:** az app egyetlen oldalból áll. Lekéri a kiválasztott pénznem árfolyamát, gépelés közben átszámolja az összeget forintra, és kapcsolat nélkül a legutóbb mentett árfolyammal dolgozik.

## Az árfolyam forrása

A Frankfurter ingyenes szolgáltatás, kulcs nem kell hozzá. Jegybankok napi árfolyamaiból dolgozik; a pénzváltók ennél rosszabb áron váltanak. Az euró forintárfolyamának címe:

```text
https://api.frankfurter.dev/v2/rate/EUR/HUF
```

A válasz egyetlen JSON-objektum. A `rate` mondja meg, hány forint egy euró:

```json
{"date":"2026-12-04","base":"EUR","quote":"HUF","rate":369.48}
```

Nyisd meg a címet a böngészőben is, mielőtt kódolni kezdesz. Más pénznemhez az `EUR` helyére annak a jele kerül. A szolgáltatás leírása: [frankfurter.dev](https://frankfurter.dev/).

## Követelmények

- **.NET 10** MAUI-projekt (*.NET MAUI App* sablon), a neve `TravelMoney`. Az app Androidon fusson, emulátoron vagy telefonon.
- A sablon képét, feliratait és számlálóját töröld.
- Csak az a vezérlő kapjon nevet (`x:Name`), amelyikre a kód hivatkozik. A név végén ott legyen a típusa, például `currencyPicker`, `resultLabel`.
- Az eseményekre a XAML-ben iratkozz fel, például `Clicked="OnRefreshClicked"`.
- A választ az `ExchangeRate` osztályba olvasd be.
- A lekérés külön osztályba kerüljön (például `RateService`), amely nem használ vezérlőt. Az appnak egyetlen `HttpClient` objektuma legyen.

## A felület vázlata

![Az Útipénz képernyője kapcsolattal és kapcsolat nélkül](images/travel-money-sketch.svg)

## Vezérlők

A nevek csak példák, a típusra utaló végződés viszont kötelező.

| példanév | típus | beállítás |
|---|---|---|
| `MainPage` | ContentPage | Title: `Útipénz` |
| `currencyPicker` | Picker | Title: `Pénznem`; a választék: `EUR`, `GBP`, `CZK`, `PLN`, `RON`, `USD` |
| `amountEntry` | Entry | Placeholder: `összeg`; Keyboard: `Numeric` |
| `resultLabel` | Label | Text: `– Ft`; FontSize: `36` |
| `rateLabel` | Label | Text: `Válassz pénznemet!` |
| `loadingIndicator` | ActivityIndicator | csak letöltés közben látszik, ezért a rajzon nincs rajta |
| `refreshButton` | Button | Text: `Frissítés` |

## Segítség

> **Új elem: JSON lekérése**
>
> ```csharp
> using System.Net.Http.Json;
>
> ExchangeRate? rate = await client.GetFromJsonAsync<ExchangeRate>("https://api.frankfurter.dev/v2/rate/EUR/HUF");
> ```
>
> Az osztály tulajdonságainak neve egyezzen a JSON kulcsaival, a kis- és nagybetű nem számít. A dátumot elég `string` típusként tárolni.

> **Új elem: ha nincs válasz**
>
> A hálózat bármikor elmehet, ezért a kérés `try` blokkba való. Két hibára számíts:
>
> - `HttpRequestException`: nincs kapcsolat, vagy a szolgáltatás hibát jelzett;
> - `TaskCanceledException`: letelt a várakozási idő. Ezt a `client.Timeout = TimeSpan.FromSeconds(10);` állítja be.

**Mentés:** egy objektumból a `JsonSerializer.Serialize(rate)` készít szöveget, a `JsonSerializer.Deserialize<ExchangeRate>(text)` alakítja vissza (`using System.Text.Json;`). A szöveget a `Preferences` tárolja, a kulcs lehet maga a pénznem jele.

## Feladatok

| # | feladat |
|---|---|
| 1. | Írd meg az `ExchangeRate` osztályt és a lekérést végző metódust. |
| 2. | Pénznem választásakor az app kérje le az árfolyamot, és írja ki a dátumával együtt: `1 EUR = 369,48 Ft (2026-12-04)`. |
| 3. | Lekérés közben forogjon a várakozásjelző, a gomb és a választólista pedig ne legyen használható. A végén akkor is álljon vissza minden, ha hiba történt. |
| 4. | Az összeg beírása közben azonnal látszódjon az átváltott érték egész forintra kerekítve, ezres tagolással: `7 390 Ft` (`{value:N0}`). |
| 5. | Ha az összeg üres, nem szám vagy negatív, `– Ft` álljon ott. Üzenet ne ugorjon fel, hiszen a felhasználó még gépel. |
| 6. | Sikeres lekérés után mentsd el az árfolyamot. Minden pénznemé külön maradjon meg. |
| 7. | Ha a lekérés nem sikerül, az app a mentett árfolyammal számoljon, és ezt mondja is meg: `Nincs kapcsolat. Mentett árfolyam: 1 EUR = 369,48 Ft (2026-12-04)`. Ha mentett árfolyam sincs, azt írja ki. |
| 8. | A *Frissítés* gomb kérje le újra a kiválasztott pénznem árfolyamát. |

**Időbeosztás (javaslat):** projekt és felület 15 perc · 1–3. feladat 25 perc · 4–5. feladat 10 perc · 6–8. feladat 25 perc.

## Ellenőrizd

Az árfolyam naponta változik, ezért a várt összeget a kiírt árfolyamból számold ki. A számok alakja a telefon nyelvétől függ: angol nyelvű telefonon `7,390 Ft` jelenik meg, ez nem hiba.

| mit csinálsz? | mi az elvárt eredmény? |
|---|---|
| `EUR` | `1 EUR = … Ft`, mellette egy friss dátum; hétvégén pénteki is lehet |
| összeg: `20` | húszszor az árfolyam, egészre kerekítve; 369,48-as árfolyamnál `7 390 Ft` |
| kitörlöd az összeget | `– Ft`, üzenet nélkül |
| összeg: `20`, a pénznem `CZK` | új árfolyam, új eredmény; az összeg megmarad |
| bekapcsolod a repülőgépes módot, *Frissítés* | `Nincs kapcsolat. Mentett árfolyam: …`; az átváltás tovább működik |
| repülőgépes módban olyan pénznem, amelyet még nem kértél le | kiírja, hogy mentett árfolyam sincs; `– Ft` |
| repülőgépes módban újraindítod az appot, `EUR` | a mentett árfolyam jelenik meg |
| kikapcsolod a repülőgépes módot, *Frissítés* | megint a friss árfolyam látszik |

## Továbbfejlesztési lehetőségek

- Lehessen visszafelé is számolni: forintból a másik pénznemre.
- Az app jegyezze meg az utoljára használt pénznemet.
- Ha a mai árfolyam már megvan, ne kérje le újra, csak a *Frissítés* gombra.
