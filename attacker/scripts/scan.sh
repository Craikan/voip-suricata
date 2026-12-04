#!/bin/sh
# Skenovani linek
TARGET=10.10.0.10
svmap $TARGET
svwar --force -m OPTIONS -e 1000-1100 udp://$TARGET:5060
