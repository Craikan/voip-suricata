# Detekce útoků na SIP ústřednu Asterisk pomocí IDS Suricata

Semestrální projekt VoIP I, VŠB-TUO FEI.
Autoři: Marek Hradil (HRA0312), Hana Klanicová (KLA0139).
Varianta: typ útoku – skenování linek, brute-force registrace, INVITE flood.

## Úvod

SIP ústředny vystavené do sítě jsou častým cílem automatizovaných útoků. Cílem
projektu je postavit izolovaný lab s ústřednou Asterisk a ukázat, že IDS Suricata
dokáže tři typické útoky na SIP detekovat a odlišit od běžného provozu.

## Současný stav

Útoky na SIP se v praxi řeší kombinací nástrojů: fail2ban nad logy Asterisku,
hraniční SBC a síťové IDS/IPS. Suricata umí díky SIP parseru pracovat přímo se
SIP metodami, takže se hodí pro detekci na úrovni sítě.

## Architektura

Celý lab běží v Dockeru na jednom stroji, v privátní síti 10.10.0.0/24:

- `asterisk` – ústředna (cíl útoků), dva SIP účty 1001 a 1002
- `suricata` – IDS, sdílí síťový jmenný prostor s Asteriskem a sleduje jeho provoz
- `attacker` – kontejner s nástroji SIPVicious a SIPp

Legálním klientem je softphone (Linphone/Zoiper) na hostiteli registrovaný na účet
1001, nebo SIPp. Reálný hardwarový telefon není potřeba.

## Spuštění

```
docker compose build
docker compose up -d
docker compose logs -f suricata
```

Alerty Suricaty se zapisují do `suricata/logs/eve.json`.

## Tři útoky a jejich detekce

| Útok | Nástroj | Pravidlo (sid) | Práh |
| --- | --- | --- | --- |
| Skenování linek | `svmap`, `svwar` | 1000001 | 20 OPTIONS / 5 s z jedné IP |
| Brute-force registrace | `svcrack` | 1000002 | 20 REGISTER / 10 s z jedné IP |
| INVITE flood | `sipp` | 1000003 | 50 INVITE / 1 s z jedné IP |

Spuštění útoků z kontejneru attacker:

```
docker compose exec attacker /scripts/scan.sh
docker compose exec attacker /scripts/bruteforce.sh
docker compose exec attacker /scripts/flood.sh
```

### Zdůvodnění prahů

Prahy jsou nastavené tak, aby je běžný provoz nepřekročil. Legitimní telefon
posílá REGISTER řádově jednou za desítky sekund a OPTIONS jako keep-alive v
podobném intervalu, takže desítky zpráv za pár sekund z jedné IP znamenají
automatizovaný nástroj, ne člověka. U INVITE flood je práh 50 hovorů za sekundu
hluboko nad tím, co vytočí reálný uživatel, ale odpovídá tomu, co generuje SIPp.

## Živá ukázka

1. Normální stav: hovor mezi 1001 a 1002 funguje, eve.json je prázdný.
2. Skenování: v eve.json naskočí alert 1000001.
3. INVITE flood: během útoku hovor ze softphonu nelze spojit, nabíhají alerty 1000003.
4. Ukázka pravidla a příslušného pcap.

## Důkazy

Ve složce `evidence/` jsou pcap záznamy a výřezy eve.json ke každému útoku
(`scan.pcap`, `bruteforce.pcap`, `flood.pcap`). Pcap se pořizuje přes tcpdump
v kontejneru nebo ve Wiresharku s filtrem `sip`.

## Vlastní názor a přínos

Suricata detekci zvládá dobře, ale sama útok nezastaví. Přirozené pokračování je
přechod do IPS režimu nebo napojení alertů na fail2ban, který útočníkovu IP
zablokuje. Prahy je nutné ladit podle reálného provozu, aby nevznikaly falešné
poplachy u větších nasazení.

## Závěr

Projekt ukazuje funkční detekci tří typů SIP útoků pomocí vlastních pravidel
Suricaty v izolovaném labu. Ke každému útoku existuje pravidlo, práh a zachycený
důkaz.

## Reference

- Asterisk dokumentace – https://docs.asterisk.org
- Suricata dokumentace – https://docs.suricata.io
- SIPVicious – https://github.com/EnableSecurity/sipvicious
- SIPp – https://sipp.readthedocs.io
- RFC 3261 (SIP)
