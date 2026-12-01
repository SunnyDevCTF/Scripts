#!/bin/bash

# --- KONFIGURATION ---
INTERFACE="eth0"                       # Netzwerkarte des Clients
CLIENT_IP="192.168.10.10/24"           # Eindeutige IP für diesen Client
GATEWAY_IP="192.168.10.254"            # Router-IP in VLAN 1
# ---------------------

echo "[*] Konfiguriere Netzwerk für VLAN 1 Client..."
ip addr flush dev $INTERFACE
ip addr add $CLIENT_IP dev $INTERFACE
ip link set $INTERFACE up

echo "[*] Setze Standardgateway..."
ip route add default via $GATEWAY_IP

echo "[*] VLAN 1 Client erfolgreich konfiguriert!"
ip route show
