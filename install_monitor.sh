#!/usr/bin/env bash
# install_monitor.sh
# Instala y configura el driver para TP-Link TL-WN722N v2/v3 (RTL8188EUS)
# en Kali Linux, habilitando soporte para modo monitor + inyección.

set -e

echo "[*] Actualizando índices de paquetes..."
sudo apt update

echo "[*] Instalando dependencias y driver realtek-rtl8188eus-dkms..."
sudo apt install -y realtek-rtl8188eus-dkms build-essential linux-headers-$(uname -r)

echo "[*] Creando archivo de blacklist para drivers conflictivos (r8188eu, rtl8xxxu)..."
sudo bash -c 'cat >/etc/modprobe.d/realtek-rtl8188eus.conf' <<EOF
blacklist r8188eu
blacklist rtl8xxxu
EOF

echo "[*] Actualizando initramfs (puede tardar un poco)..."
sudo update-initramfs -u

echo
echo "[+] Instalación y configuración del driver completadas."
echo "[+] REINICIA esta máquina Kali antes de usar start_monitor.sh"
echo
