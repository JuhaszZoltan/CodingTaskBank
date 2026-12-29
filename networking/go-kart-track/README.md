# Gokartpálya

**Alapvizsga-szintű feladat Packet Tracerben: egy címtartomány felosztása egyenlő alhálózatokra, majd a megtervezett hálózat felépítése.** Ajánlott idő: 60 perc.

Egy gokartpálya három részre bontja a hálózatát: külön alhálózatba kerül az időmérés, az iroda és a vendégek. A pálya egyetlen címtartományt kapott, a **192.168.40.0/24** hálózatot. Készíts címzési tervet, és építsd fel a hálózatot Cisco Packet Tracerben!

## A hálózat

![Egy forgalomirányító három interfészén három kapcsoló: időmérés, iroda és vendégek](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `GOKART-RT` | `2911` forgalomirányító |
| `IDO-SW`, `IRODA-SW`, `VENDEG-SW` | `2960` kapcsoló; ezeken nem kell semmit beállítanod |
| `IDOMERO` | kiszolgáló (*Server*) |
| `IDO-PC`, `IRODA-PC`, `VENDEG-PC1`, `VENDEG-PC2` | asztali gép (*PC*) |

## A címzés szabályai

- A 192.168.40.0/24 tartományt **négy egyenlő méretű** alhálózatra osztod. Az első három sorrendben az időmérésé, az irodáé és a vendégeké, a negyedik tartalék.
- A forgalomirányító mindig az alhálózat **első** kiosztható címét kapja.
- A számítógépek az alhálózat **tizedik** kiosztható címétől kezdve, egymás után kapnak címet.
- Az `IDOMERO` kiszolgáló az alhálózata **utolsó** kiosztható címét kapja.

## Feladatok

| # | feladat |
|---|---|
| 1. | Papíron vagy táblázatkezelőben töltsd ki a címzési tervet mind a négy alhálózatra: hálózati cím, maszk, első és utolsó kiosztható cím, szórási cím! |
| 2. | A szabályok alapján add meg minden eszköz IP-címét, alhálózati maszkját és alapértelmezett átjáróját! |
| 3. | Helyezd el az eszközöket, nevezd el őket, és kösd össze őket az ábra szerint! |
| 4. | A forgalomirányító neve a parancssorban is `GOKART-RT` legyen. Állítsd be és kapcsold be a három interfészét! |
| 5. | Állítsd be az öt végponti eszközt a terved alapján! |
| 6. | Próbáld végig a kapcsolatokat az ellenőrző táblázat szerint, és mentsd el a forgalomirányító beállításait! |
| \* | Szorgalmi: a pálya bővül, és a vendégeknek 100, az irodának 40, az időmérésnek 12 cím kell. Tervezd újra a tartományt **különböző méretű** alhálózatokkal, a legnagyobbal kezdve! Ezt elég papíron. |

A terved eleje:

| alhálózat | hálózati cím | maszk | első kiosztható | utolsó kiosztható | szórási cím |
|---|---|---|---|---|---|
| időmérés | 192.168.40.0 | | | | |
| iroda | | | | | |
| vendégek | | | | | |
| tartalék | | | | | |

## Ellenőrizd!

| próba | ezt kell látnod |
|---|---|
| a terved | alhálózatonként 62 kiosztható cím; a tartalék alhálózat szórási címe 192.168.40.255 |
| az `IRODA-PC` gép címe | 192.168.40.74 |
| a `VENDEG-PC1` gépről `ping` a `VENDEG-PC2` címére | válaszol |
| a `VENDEG-PC1` gépről `ping` az `IRODA-PC` címére | válaszol |
| az `IRODA-PC` böngészőjében az `IDOMERO` címe | megjelenik a kiszolgáló kezdőlapja |
| a forgalomirányítón `show ip route` | három `C` jelű sor, mindhárom alhálózat a megfelelő interfésznél |

Az első `ping` első csomagjai elveszhetnek, amíg az eszközök megismerik egymás címét. Ilyenkor add ki a parancsot még egyszer.

## Gondold végig!

- Hány kiosztható cím jutna egy alhálózatra, ha nyolc egyenlő részre osztanád a tartományt? Elég lenne ennyi negyven vendégnek?
- Miért nem kaphatja meg egyik gép sem a 192.168.40.64 címet?

## Forrás

Az ötlet a 2024. októberi középszintű informatikai ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2024osz_kozep/k_infoism_24okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
