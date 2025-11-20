# Kali RTL8188EUS Monitor Helper

Scripts para configurar y usar un adaptador TP-Link TL-WN722N v2/v3  
(con chipset **Realtek RTL8188EUS**) en **Kali Linux** con:

- Soporte de **modo monitor**
- Soporte de **inyección de paquetes**
- Integración sencilla con **Aircrack-NG**

Pensado para entornos tipo:

- Kali Linux en máquina virtual (VirtualBox/VMware)
- Kernel 6.x (por ejemplo `6.16.x`)
- Adaptador USB TP-Link TL-WN722N v2/v3 [Realtek RTL8188EUS]

> Todo lo que hagas con esto es tu responsabilidad.

---

## Archivos

- `install_monitor.sh`  
  Instala el driver `realtek-rtl8188eus-dkms` desde los repos de Kali,  
  hace blacklist de drivers conflictivos (`r8188eu`, `rtl8xxxu`)  
  y actualiza `initramfs`.

- `start_monitor.sh`  
  Detiene NetworkManager y wpa_supplicant,  
  pone `wlan0` en modo **monitor** y muestra el estado.

- `stop_monitor.sh`  
  Devuelve `wlan0` a modo **managed** y reactiva NetworkManager.

---

## Requisitos

- Kali Linux (probado en kernel 6.x)
- Acceso a Internet para instalar paquetes
- Adaptador WiFi USB compatible:
  - TP-Link TL-WN722N v2/v3
  - Chipset: Realtek **RTL8188EUS**

---

## Instalación

Clonar este repositorio:

```bash
git clone https://github.com/TU_USUARIO/kali-rtl8188eus-monitor-helper.git
cd kali-rtl8188eus-monitor-helper

Dar permisos de ejecución:

chmod +x install_monitor.sh start_monitor.sh stop_monitor.sh

Ejecutar la instalación (una sola vez por máquina Kali):

./install_monitor.sh

Cuando termine, reinicia Kali:

sudo reboot

##Uso
1. Empezar una sesión de auditoría WiFi
Cada vez que quieras usar Aircrack-NG con el adaptador en modo monitor:
./start_monitor.sh

Luego podés usar, por ejemplo:
sudo airodump-ng wlan0
sudo aireplay-ng --test wlan0

2. Volver a modo normal (navegar, etc.)
Cuando termines:
./stop_monitor.sh

Notas
    Estos scripts asumen que la interfaz del adaptador es wlan0.
    Si en tu caso es wlan1, edita las variables IFACE en los scripts.

    En una VM, normalmente sigues teniendo acceso a Internet por eth0
    (adaptador virtual), aunque wlan0 esté en modo monitor.

Disclaimer
NO lo uses para atacar redes ajenas sin autorización explícita.
El autor no se hace responsable del mal uso.
