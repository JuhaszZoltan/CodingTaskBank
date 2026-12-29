# Pékség két telephellyel

**Alapvizsga-szintű feladat Packet Tracerben: két telephely összekötése statikus útvonalakkal, az egyiken wifivel.** Ajánlott idő: 60 perc.

Egy pékség üzeme a város szélén van, a boltja a főtéren. A rendeléseket az üzem kiszolgálója tárolja, ezt a bolt pénztárgépének és az eladó tabletjének is el kell érnie. Építsd fel a két telephely hálózatát Cisco Packet Tracerben!

## A hálózat

![Két forgalomirányító összekötve: az üzemben kiszolgáló és számítógép, a boltban pénztárgép és wifi router egy tablettel](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `UZEM-RT`, `BOLT-RT` | `2911` forgalomirányító |
| `UZEM-SW`, `BOLT-SW` | `2960` kapcsoló; ezeken nem kell semmit beállítanod |
| `BOLT-WIFI` | `WRT300N` vezeték nélküli router |
| `RENDELES` | kiszolgáló (*Server*) |
| `UZEM-PC`, `KASSZA` | asztali gép (*PC*) |
| `TABLET` | tablet (*Tablet PC*) |

| eszköz | IP-cím | alhálózati maszk | alapértelmezett átjáró |
|---|---|---|---|
| `UZEM-RT`, `GigabitEthernet0/0` | 10.0.0.1 | 255.255.255.252 | – |
| `UZEM-RT`, `GigabitEthernet0/1` | 172.16.10.1 | 255.255.255.0 | – |
| `BOLT-RT`, `GigabitEthernet0/0` | 10.0.0.2 | 255.255.255.252 | – |
| `BOLT-RT`, `GigabitEthernet0/1` | 172.16.20.1 | 255.255.255.0 | – |
| `RENDELES` | 172.16.10.10 | 255.255.255.0 | 172.16.10.1 |
| `UZEM-PC` | 172.16.10.20 | 255.255.255.0 | 172.16.10.1 |
| `KASSZA` | 172.16.20.10 | 255.255.255.0 | 172.16.20.1 |
| `BOLT-WIFI`, internet felőli oldal | 172.16.20.2 | 255.255.255.0 | 172.16.20.1 |
| `BOLT-WIFI`, belső oldal | 192.168.70.1 | 255.255.255.0 | – |
| `TABLET` | automatikusan (DHCP) | | |

## Feladatok

| # | feladat |
|---|---|
| 1. | Helyezd el az eszközöket, nevezd el őket, és kösd össze őket az ábra szerint! A `BOLT-WIFI` az **Internet** portjával csatlakozzon a `BOLT-SW` kapcsolóhoz! |
| 2. | Állítsd be a számítógépek és a kiszolgáló címét a táblázat szerint! |
| 3. | Állítsd be a két forgalomirányító nevét, és add meg, majd kapcsold be az interfészeiket! |
| 4. | Az `UZEM-RT` forgalomirányítón vegyél fel **statikus útvonalat** a bolt hálózata felé! A következő ugrás címét add meg. |
| 5. | A `BOLT-RT` forgalomirányítón vegyél fel **alapértelmezett útvonalat** az üzem felé! |
| 6. | Állítsd be a `BOLT-WIFI` router külső és belső címét! A belső hálózaton ő ossza ki a címeket: 192.168.70.100-tól kezdve, egyszerre legfeljebb **20** eszköznek. |
| 7. | A wifi neve `PeksegBolt` legyen, *WPA2 Personal* védelemmel, AES titkosítással és egy legalább 12 karakteres, általad kitalált jelszóval! Csatlakoztasd a tabletet! |
| 8. | Mentsd el a két forgalomirányító beállításait! |
| \* | Szorgalmi: nézd meg a `KASSZA` gépről a `tracert 172.16.10.10` paranccsal, milyen állomásokon át jut el a csomag a kiszolgálóhoz! |

## Ellenőrizd!

| próba | ezt kell látnod |
|---|---|
| a `BOLT-RT` forgalomirányítón `ping 10.0.0.1` | a másik forgalomirányító válaszol |
| az `UZEM-RT` forgalomirányítón `show ip route` | egy `S` jelű sor: 172.16.20.0/24 |
| a `BOLT-RT` forgalomirányítón `show ip route` | egy `S*` jelű sor: 0.0.0.0/0 |
| a `KASSZA` gépről `ping 172.16.10.10` | a kiszolgáló válaszol |
| a `TABLET` címe | 192.168.70.100 és 192.168.70.119 közé esik |
| a `TABLET` böngészőjében `http://172.16.10.10` | megjelenik a kiszolgáló kezdőlapja |
| az `UZEM-PC` gépről `ping` a `TABLET` címére | **nem** válaszol, és ez így jó |

Az első `ping` első csomagjai elveszhetnek, amíg az eszközök megismerik egymás címét. Ilyenkor add ki a parancsot még egyszer.

## Gondold végig!

- Miért éri el a tablet a kiszolgálót, ha egyik forgalomirányító sem ismeri a 192.168.70.0/24 hálózatot?
- Törlöd az `UZEM-RT` statikus útvonalát. A `KASSZA` csomagja még eljut a kiszolgálóig, a `ping` mégsem sikerül. Hol akad el a válasz?

## Forrás

Az ötlet a 2019. októberi középszintű informatika ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2019osz_kozep/k_infoism_19okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
