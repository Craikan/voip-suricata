#!/bin/sh
# Skenovani linek a SIP portu
TARGET=10.10.0.10
svmap -p5060-5260 $TARGET
