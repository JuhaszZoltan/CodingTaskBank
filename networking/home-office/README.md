# Otthoni iroda

**Kezdő feladat Packet Tracerben: otthoni hálózat wifi routerrel, automatikus címkiosztással és védett vezeték nélküli hálózattal.** Ajánlott idő: 45 perc.

Egy fordító otthonról dolgozik. Van egy asztali gépe és egy hálózati nyomtatója, mindkettőt kábellel köti be, a telefonját és a tabletjét pedig wifin használja. Építsd fel az otthoni hálózatát Cisco Packet Tracerben, és kösd össze az internetszolgáltatóval!

## A hálózat

![A wifi routerhez kábellel az asztali gép és a nyomtató, wifin a telefon és a tablet, az internet portján a szolgáltató kapcsolódik](images/topology.svg)

| az ábrán | eszköz a Packet Tracerben |
|---|---|
| `WIFI` | `WRT300N` vezeték nélküli router |
| `ASZTALI` | asztali gép (*PC*) |
| `NYOMTATO` | nyomtató (*Printer*) |
| `TELEFON`, `TABLET` | okostelefon és tablet (*Smartphone*, *Tablet PC*) |
| `SZOLGALTATO` | kiszolgáló (*Server*); ez játssza az internet szerepét |

| eszköz | IP-cím | alhálózati maszk | alapértelmezett átjáró | DNS-kiszolgáló |
|---|---|---|---|---|
| `SZOLGALTATO` | 203.0.113.1 | 255.255.255.252 | – | – |
| `WIFI`, internet felőli oldal | 203.0.113.2 | 255.255.255.252 | 203.0.113.1 | 203.0.113.1 |
| `WIFI`, belső oldal | 192.168.60.1 | 255.255.255.0 | – | – |
| `NYOMTATO` | 192.168.60.10 | 255.255.255.0 | 192.168.60.1 | – |
| `ASZTALI`, `TELEFON`, `TABLET` | automatikusan (DHCP) | | | |

## Feladatok

| # | feladat |
|---|---|
| 1. | Helyezd el az eszközöket, és nevezd el őket az ábra szerint! |
| 2. | Kösd be a vezetékes eszközöket a megfelelő kábellel! A szolgáltató a wifi router **Internet** portjára, az asztali gép és a nyomtató az **Ethernet** portokra kerüljön! |
| 3. | Állítsd be a szolgáltató és a nyomtató címét a táblázat szerint! |
| 4. | A wifi router kezelőfelületén (*GUI*) add meg az internet felőli oldal címét (kézzel megadott, *Static IP* kapcsolat), majd a router belső címét! |
| 5. | A router ossza ki a címeket az otthoni eszközöknek! Az első kiosztott cím 192.168.60.50 legyen, és egyszerre legfeljebb **10** eszköz kaphasson címet. A DNS-kiszolgáló címe 203.0.113.1. |
| 6. | A vezeték nélküli hálózat neve (SSID) `ForditoIroda` legyen! A védelme *WPA2 Personal*, a titkosítása AES. A jelszót te találod ki: legalább 12 karakter legyen, kis- és nagybetűvel, számmal. |
| 7. | Cseréld le a router kezelőfelületének gyári jelszavát egy másik, erős jelszóra! |
| 8. | Az asztali gép kérjen automatikusan címet, a telefont és a tabletet pedig csatlakoztasd a wifihez! |
| \* | Szorgalmi: kapcsold be a szolgáltató gépén a DNS-szolgáltatást, és érd el, hogy a telefon böngészőjében a `www.szolgaltato.test` cím is megnyissa az oldalt! |

> **Tipp:** a router kezelőfelületén minden lapon kattints a *Save Settings* gombra, mielőtt másik lapra váltasz, különben a módosítás elvész. Ha a router belső címét átírod, az asztali gépnek új címet kell kérnie.

## Ellenőrizd!

| próba | ezt kell látnod |
|---|---|
| az `ASZTALI` parancssorában `ipconfig` | a cím 192.168.60.50 és 192.168.60.59 közé esik, az átjáró 192.168.60.1 |
| az `ASZTALI` gépről `ping 192.168.60.10` | a nyomtató válaszol |
| a `TELEFON` böngészőjében `http://203.0.113.1` | megjelenik a szolgáltató kezdőlapja |
| a `TABLET` eszközről `ping 203.0.113.1` | a szolgáltató válaszol |
| a `TABLET` wifi-jelszavában átírsz egy betűt | a tablet nem csatlakozik; a jelszót visszaírva újra igen |

Az első `ping` első csomagja elveszhet, amíg az eszközök megismerik egymás címét. Ilyenkor add ki a parancsot még egyszer.

## Gondold végig!

- Miért kapott a nyomtató kézzel beállított címet, és miért a kiosztott tartományon kívül?
- Mi történne, ha egyszerre tizenegy eszköz kérne címet a routertől?

## Forrás

Az ötlet a 2020. októberi középszintű informatikai ismeretek érettségi 1. feladatából származik (Oktatási Hivatal): [feladatlap](https://dload-oktatas.educatio.hu/erettsegi/feladatok_2020osz_kozep/k_infoism_20okt_fl.pdf). A szöveget és az adatokat átdolgoztuk, a feladatot egyszerűsítettük.
