# Dukazni balicek

Vystup ze tri utoku v labu (utocnik 10.10.0.66 -> Asterisk 10.10.0.10).
Ke kazdemu utoku je pcap (zachyceny provoz) a vytah alertu ze Suricaty.

| Utok | pcap | alerty | pravidlo |
| --- | --- | --- | --- |
| sken linek (svmap) | scan.pcap | alerts_scan.json | sid 1000001 |
| brute-force registrace (svcrack) | bruteforce.pcap | alerts_bruteforce.json | sid 1000002 |
| INVITE flood (sipp) | flood.pcap | alerts_flood.json | sid 1000003 |

pcap otevri ve Wiresharku s filtrem `sip`.
Soubory alerts_*.json jsou radky z eve.json, kde event_type je "alert".

Poznamka: svcrack heslo neprolomil, protoze Asterisk vraci 401 stejne
pro existujici i neexistujici ucty (ochrana proti enumeraci). Pokus o
brute-force Suricata presto detekuje podle poctu REGISTER.
