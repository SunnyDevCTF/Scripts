#!/bin/bash

# --- KONFIGURATION (Bitte an eure Labor-IPs anpassen) ---
IF_VLAN1="eth0"        # Interface zum VLAN 1 (z.B. eth0)
IF_VLAN2="eth1"        # Interface zum VLAN 2 (z.B. eth1)

IP_VLAN1="192.168.10.254/24"
IP_VLAN2="192.168.20.254/24"
# --------------------------------------------------------

echo "[*] Konfiguriere IP-Adressen auf dem Router..."
ip addr flush dev $IF_VLAN1
ip addr flush dev $IF_VLAN2

ip addr add $IP_VLAN1 dev $IF_VLAN1
ip addr add $IP_VLAN2 dev $IF_VLAN2

ip link set $IF_VLAN1 up
ip link set $IF_VLAN2 up

echo "[*] Aktiviere IP-Forwarding..."
sysctl -w net.ipv4.ip_forward=1
# Permanent machen:
echo "net.ipv4.ip_forward=1" > /etc/sysctl.d/99-ipforward.conf

echo "[*] Konfiguriere NAT (Masquerading) via iptables..."
# Falls iptables/nftables genutzt wird
iptables -t nat -A POSTROUTING -o $IF_VLAN2 -j MASQUERADE
iptables -t nat -A POSTROUTING -o $IF_VLAN1 -j MASQUERADE
iptables -A FORWARD -i $IF_VLAN1 -o $IF_VLAN2 -j ACCEPT
iptables -A FORWARD -i $IF_VLAN2 -o $IF_VLAN1 -j ACCEPT

echo "[*] Router-Konfiguration abgeschlossen!"
ip a
