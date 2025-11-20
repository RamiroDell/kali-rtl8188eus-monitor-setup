#!/usr/bin/env bash
# stop_monitor.sh
# Devuelve la interfaz wlan0 a modo managed y reactiva NetworkManager.

set -e

IFACE="wlan0"

echo "[*] Bajando interfaz ${IFACE}..."
sudo ip link set "${IFACE}" down

echo "[*] Configurando ${IFACE} en modo MANAGED (normal)..."
sudo iw dev "${IFACE}" set type managed

echo "[*] Levantando interfaz ${IFACE}..."
sudo ip link set "${IFACE}" up

echo "[*] Iniciando NetworkManager..."
sudo systemctl start NetworkManager

echo
echo "[+] Estado actual de la interfaz:"
iwconfig "${IFACE}" || true
echo
echo "[+] ${IFACE} volvió a modo normal. Ya podés usar el WiFi para navegar."
echo
