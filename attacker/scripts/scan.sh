#!/bin/sh
# Skenovani linek - hleda SIP zarizeni a platne ucty
TARGET=10.10.0.10
svmap $TARGET
svwar -m INVITE -e 1000-1010 $TARGET
