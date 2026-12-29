# Városi könyvtár

**Alapvizsga-szintű feladat Packet Tracerben: két hálózat összekötése egy forgalomirányítóval, konzolkábeles beállítással.** Ajánlott idő: 60 perc.

A városi könyvtárban az olvasóterem gépei és a könyvtárosok gépei külön hálózatban vannak. Az olvasóknak mégis el kell érniük a katalógust, amely a munkaterület kiszolgálóján fut. Építsd fel a két hálózatot Cisco Packet Tracerben, és kösd össze őket egy forgalomirányítóval!

## A hálózat

![A forgalomirányító két oldalán egy-egy kapcsoló: az egyiken két olvasótermi gép, a másikon a könyvtáros gépe, a katalógus és a nyomtató](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `KONYVTAR-RT` | `2911` forgalomirányító |
| `OLVASO-SW`, `MUNKA-SW` | `2960` kapcsoló |
| `OLVASO-PC1`, `OLVASO-PC2`, `MUNKA-PC` | asztali gép (*PC*) |
| `KATALOGUS` | kiszolgáló (*Server*) |
| `NYOMTATO` | nyomtató (*Printer*) |

| eszköz | IP-cím | alhálózati maszk | alapértelmezett átjáró |
|---|---|---|---|
| `KONYVTAR-RT`, `GigabitEthernet0/0` | 192.168.20.1 | 255.255.255.0 | – |
| `KONYVTAR-RT`, `GigabitEthernet0/1` | 192.168.30.1 | 255.255.255.0 | – |
| `OLVASO-PC1` | 192.168.20.11 | 255.255.255.0 | 192.168.20.1 |
| `OLVASO-PC2` | 192.168.20.12 | 255.255.255.0 | 192.168.20.1 |
| `MUNKA-PC` | 192.168.30.11 | 255.255.255.0 | 192.168.30.1 |
| `KATALOGUS` | 192.168.30.10 | 255.255.255.0 | 192.168.30.1 |
| `NYOMTATO` | 192.168.30.20 | 255.255.255.0 | 192.168.30.1 |

## Feladatok

| # | feladat |
|---|---|
| 1. | Helyezd el az eszközöket, nevezd el őket, és kösd össze őket az ábra szerint, a megfelelő kábelekkel! |
| 2. | Állítsd be a számítógépek, a kiszolgáló és a nyomtató címét a táblázat alapján! |
| 3. | Kösd össze **konzolkábellel** a `MUNKA-PC` soros portját (*RS 232*) a forgalomirányító konzolportjával! A 4–8. feladatot a gép *Terminal* programjából végezd el, ne a forgalomirányító *CLI* lapján! |
| 4. | A forgalomirányító neve a parancssorban is `KONYVTAR-RT` legyen! |
| 5. | A rendszergazdai (privilegizált) módot titkosított jelszó (*enable secret*), a konzolos bejelentkezést külön jelszó védje! A jelszavakat te találod ki. |
| 6. | Állítsd be a két interfész címét, és kapcsold be őket! Mindkettő kapjon rövid leírást (*description*), amelyből kiderül, melyik hálózathoz tartozik! |
| 7. | Bejelentkezéskor jelenjen meg ez a figyelmeztetés: `Csak a konyvtar munkatarsainak!` |
| 8. | Mentsd el a beállításokat úgy, hogy újraindítás után is megmaradjanak! |
| \* | Szorgalmi: írd át a katalógus kezdőlapját (*Services → HTTP → index.html*) úgy, hogy a könyvtár neve és három könyv címe szerepeljen rajta! |

## Ellenőrizd!

| próba | ezt kell látnod |
|---|---|
| az `OLVASO-PC1` gépről `ping 192.168.20.12` | válaszol: a saját hálózaton belül a forgalomirányító nem kell hozzá |
| az `OLVASO-PC1` gépről `ping 192.168.30.20` | a nyomtató is válaszol, pedig másik hálózatban van |
| az `OLVASO-PC2` böngészőjében `http://192.168.30.10` | megjelenik a katalógus kezdőlapja |
| a forgalomirányítón `show ip interface brief` | a két használt interfész állapota `up`, a protokollé is `up` |
| a forgalomirányítón `show ip route` | két `C` jelű sor: a 192.168.20.0/24 és a 192.168.30.0/24 hálózat |
| a forgalomirányítón `reload`, majd új bejelentkezés | megjelenik a figyelmeztetés, a név és a címek megmaradtak |

Az első `ping` első csomagjai elveszhetnek, amíg az eszközök megismerik egymás címét. Ilyenkor add ki a parancsot még egyszer.

## Gondold végig!

- Az `OLVASO-PC1` gépen kitörlöd az alapértelmezett átjárót. Mit ér el még, és mit nem?
- Miért kell a forgalomirányítónak mindkét hálózatban külön cím?

## Forrás

Az ötlet a 2019. májusi középszintű informatika ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019tavasz_kozep/k_infoism_19maj_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
