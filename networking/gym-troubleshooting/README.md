# Edzőterem: hat hiba a hálózatban

**Alapvizsga-szintű hibakereső feladat Packet Tracerben: egy hibásan beállított hálózat felépítése, majd a hibák megkeresése és kijavítása.** Ajánlott idő: 60 perc.

Egy edzőterem hálózatát sietve állították be, és több dolog nem működik benne. Építsd fel a hálózatot Cisco Packet Tracerben **pontosan úgy, ahogy most van**, a hibáival együtt, aztán keresd meg és javítsd ki mind a hat hibát!

## A hálózat

![A forgalomirányító egyik oldalán az iroda két számítógéppel és egy kiszolgálóval, a másikon az edzőterem a recepció gépével és egy wifi routerrel](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `EDZO-RT` | `2911` forgalomirányító |
| `IRODA-SW`, `TEREM-SW` | `2960` kapcsoló; a `TEREM-SW` beállítás nélkül is jó |
| `TEREM-WIFI` | `WRT300N` vezeték nélküli router |
| `SZERVER` | kiszolgáló (*Server*) |
| `IRODA-PC1`, `IRODA-PC2`, `RECEPCIO` | asztali gép (*PC*) |
| `TABLET` | tablet (*Tablet PC*) |

## A terv

Így kellene működnie:

- az iroda hálózata 192.168.10.0/24, az edzőteremé 192.168.20.0/24, a wifié 192.168.30.0/24;
- a forgalomirányító mindkét hálózatában az első kiosztható címet kapja, és ez a többi eszköz alapértelmezett átjárója;
- minden eszköz eléri a kiszolgálót, a tablet is.

## Az állapot most

A forgalomirányító és az irodai kapcsoló mostani beállításai fájlban vannak: [`router-config.txt`](router-config.txt) és [`office-switch-config.txt`](office-switch-config.txt). Nyisd meg az eszköz *CLI* lapját, ha megkérdezi, elinduljon-e a kezdeti beállítás (*initial configuration dialog*), válaszolj nemmel, nyomj Entert, majd illeszd be a fájl teljes tartalmát!

A végponti eszközök:

| eszköz | IP-cím | alhálózati maszk | alapértelmezett átjáró |
|---|---|---|---|
| `IRODA-PC1` | 192.168.10.11 | 255.255.255.0 | 192.168.10.1 |
| `IRODA-PC2` | 192.168.10.12 | 255.255.255.0 | 192.168.10.254 |
| `SZERVER` | 192.168.10.200 | 255.255.255.0 | 192.168.10.1 |
| `RECEPCIO` | 192.168.20.11 | 255.255.255.0 | 192.168.20.1 |
| `TABLET` | automatikusan (DHCP) | | |

A `TEREM-WIFI` router:

| beállítás | érték |
|---|---|
| internet felőli oldal (*Static IP*) | 192.168.20.2, maszk 255.255.255.0, átjáró 192.168.20.254 |
| belső oldal | 192.168.30.1, maszk 255.255.255.0 |
| címkiosztás | 192.168.30.100-tól, legfeljebb 30 eszköznek |
| wifi neve | `EdzoTerem` |
| védelem | *WPA2 Personal*, AES, jelszó: `Guggolas-3x12` |

A tableten az `EdzoTerem` hálózathoz ezt a jelszót írták be: `Guggolas-3x21`.

## Mit panaszolnak?

- A recepció gépe semmit nem ér el, még a saját átjáróját sem.
- Az `IRODA-PC2` csak az irodán belül lát mindent, kifelé nem.
- A rendszergazda a recepcióról nem éri el az irodai kapcsolót.
- A tablet nem használható.

Egy panasznak több oka is lehet, és egy javítás után új hiba bukkanhat fel, amelyet az előző eddig eltakart.

## Feladatok

| # | feladat |
|---|---|
| 1. | Építsd fel a hálózatot az ábra szerint, és állítsd be pontosan a mostani, hibás állapotra! A forgalomirányítón az iroda a `GigabitEthernet0/0`, az edzőterem a `GigabitEthernet0/1` interfészre kerüljön! |
| 2. | A javítás előtt próbáld végig az ellenőrző táblázatot, és jegyezd fel, mi működik és mi nem! |
| 3. | Keresd meg a hibákat a működő szimulációban! Haladj sorban: él-e a kapcsolat, jó-e a cím és a maszk, jó-e az átjáró, és csak utána jöjjön a távolabbi hálózat! |
| 4. | Egyszerre csak **egy** hibát javíts, és minden javítás után ismételd meg a próbát! |
| 5. | Készíts hibanaplót: mi volt a tünet, mivel találtad meg az okát, mit változtattál! |
| 6. | Mentsd el a forgalomirányító és az irodai kapcsoló javított beállításait! |
| \* | Szorgalmi: rejts el te is két hibát a hálózatban, és add oda valakinek, hogy keresse meg! |

Hasznos parancsok: a számítógépeken `ipconfig`, `ping`, `tracert`; az eszközökön `show ip interface brief`, `show ip route`, `show running-config`.

## Ellenőrizd!

Ha mind a hat hibát kijavítottad, ezek mind sikerülnek:

| próba | ezt kell látnod |
|---|---|
| az `IRODA-PC1` gépről `ping 192.168.10.200` | válaszol (ez a javítás előtt is működött) |
| az `IRODA-PC2` gépről `ping 192.168.20.11` | a recepció gépe válaszol |
| a `RECEPCIO` gépről `ping 192.168.20.1` | az átjáró válaszol |
| a `RECEPCIO` gépről `ping 192.168.10.200` | a kiszolgáló válaszol |
| a `RECEPCIO` gépről `ping 192.168.10.2` | az irodai kapcsoló válaszol |
| a `TABLET` címe | 192.168.30.100 és 192.168.30.129 közé esik |
| a `TABLET` böngészőjében `http://192.168.10.200` | megjelenik a kiszolgáló kezdőlapja |

Az első `ping` első csomagjai elveszhetnek, amíg az eszközök megismerik egymás címét. Ilyenkor add ki a parancsot még egyszer, mielőtt hibát keresel.

## Forrás

Az ötlet a 2023. októberi középszintű informatikai ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2023osz_kozep/k_infoism_23okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
