#!/usr/bin/env bash
# Sber dukazu: pro kazdy utok odchyti pcap a vytahne odpovidajici alerty
set -e
cd "$(dirname "$0")"
mkdir -p evidence

grab () {
  name=$1; script=$2; secs=$3
  echo ">>> $name (capture ${secs}s)"
  docker compose exec -dT attacker sh -c "timeout $secs tcpdump -i eth0 -w /evidence/$name.pcap host 10.10.0.10 2>/dev/null"
  sleep 1
  docker compose exec -T attacker /scripts/$script || true
  sleep "$secs"
}

grab scan scan.sh 6
grab bruteforce bruteforce.sh 12
grab flood flood.sh 28

sleep 2
grep '"signature_id":1000001' suricata/logs/eve.json > evidence/alerts_scan.json || true
grep '"signature_id":1000002' suricata/logs/eve.json > evidence/alerts_bruteforce.json || true
grep '"signature_id":1000003' suricata/logs/eve.json > evidence/alerts_flood.json || true

echo "=== shrnuti dukazu ==="
for f in scan bruteforce flood; do
  a=$(wc -l < evidence/alerts_$f.json 2>/dev/null | tr -d ' ')
  p=$(du -h evidence/$f.pcap 2>/dev/null | cut -f1)
  echo "$f: alertu=$a pcap=$p"
done
