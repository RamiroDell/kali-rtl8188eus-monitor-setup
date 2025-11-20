# kali-rtl8188eus-monitor-setup
Scripts para instalar, configurar y usar un adaptador **TP-Link TL-WN722N v2/v3**  
(con chipset **Realtek RTL8188EUS**) en **Kali Linux**, con:

- Soporte de **modo monitor**
- Soporte de **inyección de paquetes**
- Integración sencilla con **Aircrack-NG**

Pensado para:

- Kali Linux en máquina virtual (VirtualBox/VMware)
- Kernel 6.x
- Adaptador USB TP-Link TL-WN722N v2/v3 [Realtek RTL8188EUS]
 
> Todo lo que hagas con estos scripts es tu responsabilidad.

---

## Archivos

- `install_monitor.sh`  
  Instala el driver `realtek-rtl8188eus-dkms` desde los repos de Kali,  
  hace blacklist de los drivers conflictivos (`r8188eu`, `rtl8xxxu`)  
  y actualiza `initramfs`.

- `start_monitor.sh`  
  Detiene NetworkManager y wpa_supplicant,  
  pone la interfaz `wlan0` en modo **monitor** y muestra el estado actual.

- `stop_monitor.sh`  
  Devuelve `wlan0` a modo **managed** (normal)  
  y reactiva NetworkManager para volver a navegar.

---

## Requisitos

- Kali Linux (probado en kernel 6.x, en VM)
- Acceso a Internet para instalar paquetes
- Adaptador WiFi USB:
  - TP-Link TL-WN722N v2/v3
  - Chipset: Realtek **RTL8188EUS**

---

## Instalación

Clonar este repositorio:

```bash
git clone https://github.com/RamiroDell/kali-rtl8188eus-monitor-setup.git
cd kali-rtl8188eus-monitor-setup

Dar permisos de ejecución a los scripts:
chmod +x install_monitor.sh start_monitor.sh stop_monitor.sh

Ejecutar la instalación (una sola vez por cada máquina Kali):
./install_monitor.sh

Cuando termine, reinicia Kali:
sudo reboot

Uso
1. Empezar una sesión de auditoría WiFi (modo monitor)
Cada vez que quieras usar Aircrack-NG con el adaptador en modo monitor:
./start_monitor.sh

Luego podés usar, por ejemplo:
sudo airodump-ng wlan0
sudo aireplay-ng --test wlan0
    Nota: estos scripts asumen que la interfaz del adaptador es wlan0.
    Si en tu sistema aparece como wlan1, edita la variable IFACE dentro de los scripts.

2. Volver a modo normal (para navegar)
Cuando termines de usar modo monitor / inyección:
./stop_monitor.sh

Después de eso, la interfaz vuelve a modo managed
y NetworkManager se reactiva para poder usar el WiFi normalmente.
Notas
    En una máquina virtual, Kali suele seguir teniendo Internet por eth0
    (adaptador de red virtual), incluso cuando wlan0 está en modo monitor.
    Este repo está pensado para práctica de seguridad WiFi
    con el TP-Link TL-WN722N v2/v3 (RTL8188EUS).

Disclaimer

NO lo uses para atacar redes ajenas sin autorización explícita.
El autor no se hace responsable del uso indebido de estas herramientas.
