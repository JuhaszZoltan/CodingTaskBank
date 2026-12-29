# Kisvasút

**Alapvizsga-szintű feladat Packet Tracerben: forgalomirányító és kapcsoló biztonságos távoli elérése SSH-val.** Ajánlott idő: 60 perc.

Egy erdei kisvasút állomásán két kis hálózat működik: a forgalomirányításé és a pénztáré. A rendszergazda eddig mindig a gépteremig sétált, ha állítani kellett valamit. Mostantól a hálózat bármelyik gépéről el akarja érni az eszközöket, de csak titkosított kapcsolaton. Építsd fel a hálózatot Cisco Packet Tracerben, és készítsd elő a távoli elérést!

## A hálózat

![A forgalomirányító egyik oldalán a forgalmi kapcsoló és gép, a másikon a pénztári kapcsoló és gép](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `ALLOMAS-RT` | `2911` forgalomirányító |
| `FORGALOM-SW`, `PENZTAR-SW` | `2960` kapcsoló; a `PENZTAR-SW` kapcsolón nem kell semmit beállítanod |
| `FORGALOM-PC`, `PENZTAR-PC` | asztali gép (*PC*) |

| eszköz | IP-cím | alhálózati maszk | alapértelmezett átjáró |
|---|---|---|---|
| `ALLOMAS-RT`, `GigabitEthernet0/0` | 10.20.1.1 | 255.255.255.0 | – |
| `ALLOMAS-RT`, `GigabitEthernet0/1` | 10.20.2.1 | 255.255.255.0 | – |
| `FORGALOM-SW`, `VLAN 1` | 10.20.1.2 | 255.255.255.0 | 10.20.1.1 |
| `FORGALOM-PC` | 10.20.1.10 | 255.255.255.0 | 10.20.1.1 |
| `PENZTAR-PC` | 10.20.2.10 | 255.255.255.0 | 10.20.2.1 |

A `FORGALOM-SW` kapcsolón a `FORGALOM-PC` a `FastEthernet0/1`, a forgalomirányító a `GigabitEthernet0/1` portra kerüljön!

## Feladatok

| # | feladat |
|---|---|
| 1. | Helyezd el az eszközöket, nevezd el őket, és kösd össze őket az ábra szerint! Állítsd be a két számítógép címét! |
| 2. | Az első beállításhoz még konzolkapcsolat kell: kösd a `FORGALOM-PC` gépet konzolkábellel előbb a forgalomirányítóhoz, majd a `FORGALOM-SW` kapcsolóhoz, és a gép *Terminal* programjában dolgozz! |
| 3. | Állítsd be a forgalomirányító és a `FORGALOM-SW` nevét és címét a táblázat szerint! A kapcsolónak alapértelmezett átjáró is kell. |
| 4. | Mindkét eszközön védje titkosított jelszó (*enable secret*) a rendszergazdai módot! |
| 5. | Mindkét eszközön hozz létre egy `gepesz` nevű felhasználót titkosítva tárolt jelszóval (*secret*)! A jelszavakat te találod ki; legalább 10 karakteresek legyenek. |
| 6. | Készítsd elő az SSH-t mindkét eszközön: a tartománynév `kisvasut.test`, az RSA-kulcs legalább 1024 bites, az SSH 2-es verziójú legyen! |
| 7. | Mindkét eszköz **összes** virtuális terminálvonalán (*vty*) csak SSH-val lehessen belépni, a helyi felhasználóval! Nézd meg, hány ilyen vonal van az eszközön! |
| 8. | Kapcsold le a `FORGALOM-SW` minden használaton kívüli portját! |
| 9. | Mentsd el mindkét eszköz beállításait, majd húzd ki a konzolkábelt! |
| \* | Szorgalmi: a kapcsolat öt perc tétlenség után magától bontson! |

## Ellenőrizd!

| próba | ezt kell látnod |
|---|---|
| a `PENZTAR-PC` parancssorában `ping 10.20.1.10` | a másik hálózat gépe válaszol |
| a `PENZTAR-PC` gépről `ssh -l gepesz 10.20.2.1` | jelszót kér, majd belépsz a forgalomirányítóra |
| a `PENZTAR-PC` gépről `ssh -l gepesz 10.20.1.2` | a kapcsolóra is be tudsz lépni, pedig másik hálózatban van |
| a `PENZTAR-PC` gépről `telnet 10.20.2.1` | nem enged be |
| mindkét eszközön `show running-config` | egyik jelszavad sem olvasható ki belőle |
| a kapcsolón `show ip interface brief` | csak a `Vlan1`, a `FastEthernet0/1` és a `GigabitEthernet0/1` állapota `up`, a többi port le van kapcsolva |

Az `ssh` parancs kapcsolója kis `l` betű, nem egyes.

## Gondold végig!

- Melyik próba nem sikerülne, ha a kapcsolón kimaradna az alapértelmezett átjáró?
- Miért baj, ha a rendszergazda telnettel jelentkezik be, amikor a hálózaton más is hallgatózhat?

## Forrás

Az ötlet a 2022. októberi középszintű informatikai ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2022osz_kozep/k_infoism_22okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
