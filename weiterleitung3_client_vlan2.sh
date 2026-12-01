#!/bin/bash

# --- KONFIGURATION ---
INTERFACE="eth0"                       # Netzwerkarte des Clients
CLIENT_IP="192.168.20.10/24"           # Eindeutige IP für diesen Client
GATEWAY_IP="192.168.20.254"            # Router-IP in VLAN 2
# ---------------------

echo "[*] Konfiguriere Netzwerk für VLAN 2 Client..."
ip addr flush dev $INTERFACE
ip addr add $CLIENT_IP dev $INTERFACE
ip link set $INTERFACE up

echo "[*] Setze Standardgateway..."
ip route add default via $GATEWAY_IP

echo "[*] VLAN 2 Client erfolgreich konfiguriert!"
ip route show
