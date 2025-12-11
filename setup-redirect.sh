#!/bin/bash

# Liste des IPs IoT à router via YARP
YARP_IPS=(
    "192.168.60.20"
    "192.168.60.21"
    "192.168.60.22"
)

# Nettoyer les règles existantes (optionnel)
sudo iptables -t nat -F YARP_REDIRECT 2>/dev/null || true
sudo iptables -t nat -X YARP_REDIRECT 2>/dev/null || true

# Créer une chaîne pour YARP
sudo iptables -t nat -N YARP_REDIRECT

# Rediriger HTTP et HTTPS vers YARP pour les IPs spécifiques
for IP in "${YARP_IPS[@]}"; do
    echo "Redirecting $IP traffic to YARP"
    
    # HTTP → 8080
    sudo iptables -t nat -A YARP_REDIRECT -s $IP -p tcp --dport 80 -j REDIRECT --to-port 8080
    
    # HTTPS → 8443
    sudo iptables -t nat -A YARP_REDIRECT -s $IP -p tcp --dport 443 -j REDIRECT --to-port 8443
done

# Appliquer la chaîne sur PREROUTING
sudo iptables -t nat -A PREROUTING -i wlan0 -j YARP_REDIRECT

# Sauvegarder
sudo netfilter-persistent save

echo "YARP redirect configured for ${#YARP_IPS[@]} IPs"