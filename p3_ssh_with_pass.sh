#/!bin/bash

if [ "$#" -ne 3 ]; then
	echo "Usage: $0 <IP> <USER> <PASSWORD>"
	exit 1
fi

IP="$1"
USER="$2"
PASS="$3"

if ping -c 1 -W 2 "$IP" > /dev/null 2>&1; then
	echo "Server is reachable. Sending /etc/passwd..."
	sshpass -p "$PASS" scp /etc/passwd "$USER@$IP:/home/$USER/" \
		&& echo "File sent successfully" \
		|| echo "Failed to send file"
else
	echo "Server is not reachable"
	exit 1
fi

