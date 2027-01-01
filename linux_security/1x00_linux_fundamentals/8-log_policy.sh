#!/bin/bash
mkdir -p "$1" && chown root:$2 "$1" && chmod 2750 "$1" && printf '%s\n' "$1/*.log {" "    daily" "    rotate 7" "    missingok" "    notifempty" "    compress" "    create 0640 root www-data" "}" > /etc/logrotate.d/app && chown root:root /etc/logrotate.d/app && chmod 644 /etc/logrotate.d/app
