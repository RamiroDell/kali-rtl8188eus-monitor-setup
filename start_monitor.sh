#!/usr/bin/env bash
# start_monitor.sh
# Pone la interfaz wlan0 en modo monitor para usar con Aircrack-NG.

set -e

IFACE="wlan0"

echo "[*] Deteniendo NetworkManager y wpa_supplicant..."
sudo systemctl stop NetworkManager || true
sudo pkill wpa_supplicant 2>/dev/null || true

echo "[*] Bajando interfaz ${IFACE}..."
sudo ip link set "${IFACE}" down

echo "[*] Configurando ${IFACE} en modo MONITOR..."
sudo iw dev "${IFACE}" set type monitor

echo "[*] Levantando interfaz ${IFACE}..."
sudo ip link set "${IFACE}" up

echo
echo "[+] Estado actual de la interfaz:"
iwconfig "${IFACE}" || true
echo
echo "[+] ${IFACE} está en modo MONITOR."
echo "    Ejemplos de uso:"
echo "      sudo airodump-ng ${IFACE}"
echo "      sudo aireplay-ng --test ${IFACE}"
echo
