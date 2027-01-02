#!/bin/bash
dpkg -s "$1" &>/dev/null || { apt-get update -qq && apt-get install -y -qq "$1" >/dev/null; }
rule="password requisite pam_pwquality.so retry=3 minlen=12 minclass=3"
if grep -q "pam_pwquality.so" "$2"; then
    sed -i "/pam_pwquality\.so/s/.*/$rule/" "$2"
else
    sed -i "1i $rule" "$2"
fi
