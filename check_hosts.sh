#!/bin/bash

while read -r ip host rest; do
    
    [[ -z "$ip" || "$ip" =~ ^# ]] && continue

   
    if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        echo "IP valid: $ip pentru host-ul $host"
    else
        echo "IP invalid: $ip pentru host-ul $host"
    fi
done < /etc/hosts
