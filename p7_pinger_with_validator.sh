#!/bin/bash

IP_FILE="ips.txt"
LOG_DIR="./logs"

HOSTNAME=$(hostname)
DATE=$(date +%Y-%m-%d)
LOG_FILE="$LOG_DIR/ping_${HOSTNAME}_${DATE}.log"

mkdir -p "$LOG_DIR"

is_valid_ip() {
    local ip=$1
    local regex='^((25[0-5]|2[0-4][0-9]|1?[0-9]{1,2})\.){3}(25[0-5]|2[0-4][0-9]|1?[0-9]{1,2})$'
    [[ $ip =~ $regex ]]
}

while read -r IP; do
    [ -z "$IP" ] && continue
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

    if ! is_valid_ip "$IP"; then
        echo "$TIMESTAMP | $IP | invalid IP" >> "$LOG_FILE"
        continue
    fi

    if ping -c 1 -W 2 "$IP" > /dev/null 2>&1; then
        echo "$TIMESTAMP | $IP | reachable" >> "$LOG_FILE"
    else
        echo "$TIMESTAMP | $IP | unreachable" >> "$LOG_FILE"
    fi

done < "$IP_FILE"
