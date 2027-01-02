#!/bin/bash
useradd -m -s /bin/bash "$1"
passwd -l "$1"
home=$(getent passwd "$1"|cut -d: -f6)
mkdir -p "$home/.ssh"
echo "$2">>"$home/.ssh/authorized_keys"
chmod 700 "$home/.ssh"
chmod 600 "$home/.ssh/authorized_keys"
chown -R "$1:$1" "$home/.ssh"
