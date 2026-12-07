#!/bin/bash

verifica_dns() {
    local hostname="$1"
    local ip_asteptat="$2"
    local dns_server="$3"

    local ip_gasit
    ip_gasit=$(nslookup "$hostname" "$dns_server" 2>/dev/null | awk '/^Address: / { print $2 }' | tail -n 1)

    if [[ -z "$ip_dns" ]]; then
        echo "[EROARE] Nu s-a putut rezolva $host folosind DNS-ul $dns_server"
    elif [ "$ip_gasit" = "$ip_asteptat" ]; then
        echo "[SUCCES] $hostname -> $ip_asteptat validat prin DNS $dns_server"
        return 0
    else
        echo "[EROARE] $hostname -> IP-ul nu corespunde (Gasit: ${ip_gasit:-nimic}, Asteptat: $ip_asteptat)"
        return 1
    fi
}

while read -r ip host rest; do
    [[ -z "$ip" || "$ip" =~ ^"#" || "$host" == "localhost" ]] && continue
    if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        verifica_dns "$host" "$ip" "8.8.8.8"
    fi
done < /etc/hosts


