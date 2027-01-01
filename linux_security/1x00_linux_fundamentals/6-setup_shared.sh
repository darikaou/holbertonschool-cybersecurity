#!/bin/bash
mkdir -p "$1" && chown "$(id -un)":"$2" "$1" && chmod 3770 "$1"
