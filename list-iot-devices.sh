#!/bin/bash

echo "=== Appareils IoT connectés ==="
echo ""
echo "MAC Address       | IP            | Nom"
echo "------------------|---------------|------------------"

cat /var/lib/misc/dnsmasq.leases | while read line; do
    MAC=$(echo $line | awk '{print $2}')
    IP=$(echo $line | awk '{print $3}')
    NAME=$(echo $line | awk '{print $4}')
    echo "$MAC | $IP | $NAME"
done

echo ""
echo "=== Réservations configurées ==="
grep "dhcp-host=" /etc/dnsmasq.d/dhcp-reservations.conf 2>/dev/null || echo "Aucune"