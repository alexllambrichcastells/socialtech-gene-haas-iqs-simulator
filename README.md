# Simulador del taller Gene Haas de IQS para SocialTech Challenge 2027

Simulador en Gazebo del taller Gene Haas de IQS, con el robot Tracer2 listo para usar desde ROS 2. Incluye la sala de máquinas, la sala de células y el robot con LiDAR 2D.

El simulador no incluye mapeo, localización ni navegación: cada equipo los aporta con su propio software.

Elegid según vuestro ordenador:

- [Ubuntu 24.04](#cómo-iniciarlo-en-ubuntu-4-pasos)
- [Windows, con WSL](#cómo-iniciarlo-en-windows-con-wsl)

## Cómo iniciarlo en Ubuntu: 4 pasos

Hace falta Ubuntu 24.04, internet y unos 20 GB libres.

Abrid una terminal (`Ctrl+Alt+T`), copiad cada bloque y pegadlo con `Ctrl+Mayús+V`. Al escribir la contraseña no se ve nada: es normal.

**1. Descargar**

```bash
sudo apt update && sudo apt install -y git
git clone https://github.com/alexllambrichcastells/socialtech-gene-haas-iqs-simulator.git
cd socialtech-gene-haas-iqs-simulator
```

**2. Instalar** (solo la primera vez; tarda, porque descarga ROS 2 y Gazebo)

```bash
./instalar.sh
```

**3. Arrancar**

```bash
./arrancar.sh
```

Se abre Gazebo y, a los pocos segundos, aparece el robot en la salida del circuito, mirando a la puerta de cristal:

![Tracer2 en el punto 1, visto desde detrás: al fondo, la puerta de cristal y la sala de máquinas](docs/img/punto1_salida.png)

**4. Mover el robot**, en otra terminal:

```bash
cd ~/socialtech-gene-haas-iqs-simulator
./mover.sh
```

Haced clic en esa segunda terminal (no en la ventana de Gazebo) y pulsad `i` para avanzar y `k` para parar.

Para cerrar, `Ctrl+C` en cada terminal. Otro día bastan los pasos 3 y 4, entrando antes en la carpeta con `cd ~/socialtech-gene-haas-iqs-simulator`.

## Cómo iniciarlo en Windows con WSL

WSL es Ubuntu dentro de Windows. Hace falta Windows 11, o Windows 10 actualizado (22H2), internet y unos 20 GB libres.

**Antes de empezar: instalar Ubuntu** (solo la primera vez)

Abrid **PowerShell** como administrador y ejecutad:

```powershell
wsl --install -d Ubuntu-24.04
```

Reiniciad si lo pide. Después abrid **Ubuntu 24.04** desde el menú Inicio y cread un usuario y una contraseña.

A partir de aquí, todo se escribe en la ventana de **Ubuntu 24.04**, no en PowerShell. Copiad cada bloque y pegadlo con `Ctrl+Mayús+V`. Al escribir la contraseña no se ve nada: es normal.

**1. Descargar**

```bash
cd ~
sudo apt update && sudo apt install -y git
git clone https://github.com/alexllambrichcastells/socialtech-gene-haas-iqs-simulator.git
cd socialtech-gene-haas-iqs-simulator
```

**2. Instalar** (solo la primera vez; tarda, porque descarga ROS 2 y Gazebo)

```bash
./instalar.sh
```

**3. Arrancar**

```bash
./arrancar.sh
```

Si la ventana de Gazebo sale negra o se cierra sola, usad este otro:

```bash
./arrancar.sh gui_software:=true
```

**4. Mover el robot.** Abrid otra ventana de **Ubuntu 24.04** desde el menú Inicio:

```bash
cd ~/socialtech-gene-haas-iqs-simulator
./mover.sh
```

Haced clic en esa segunda ventana (no en la de Gazebo) y pulsad `i` para avanzar y `k` para parar.

Para cerrar, `Ctrl+C` en cada ventana de Ubuntu. Otro día bastan los pasos 3 y 4, entrando antes en la carpeta con `cd ~/socialtech-gene-haas-iqs-simulator`.

Más información: [guía de WSL](docs/GUIA_WSL.md).

## Teclas para mover el robot

| Tecla | Acción |
|---|---|
| `i` / `,` | avanzar / retroceder |
| `j` / `l` | girar a la izquierda / derecha |
| `u` / `o` | avanzar girando a la izquierda / derecha |
| `k` | **parar** |
| `q` / `z` | aumentar / reducir la velocidad |

El robot no se para al soltar la tecla: sigue con la última orden hasta que pulséis `k`.

## Mover la vista en Gazebo

| Acción | Ratón |
|---|---|
| Zoom | rueda |
| Desplazar | arrastrar con el botón izquierdo |
| Girar | arrastrar con la rueda pulsada, o `Mayús` + botón izquierdo |

## Si algo falla

- **La ventana de Gazebo sale negra o se cierra sola:** arrancad con `./arrancar.sh gui_software:=true`.
- **El robot no se mueve:** haced clic en la terminal de `./mover.sh` y usad las teclas en minúscula.
- **Otros casos:** [guía de inicio](docs/GUIA_INICIO.md#si-algo-falla) o, en Windows, [guía de WSL](docs/GUIA_WSL.md#si-algo-falla).

## Ordenador orientativo

Estimado a partir del consumo medido en un portátil con i7-11800H:

| | Mínimo | Recomendado |
|---|---|---|
| Procesador | 4 núcleos, Intel o AMD de 64 bits | 6-8 núcleos |
| RAM | 8 GB | 16 GB |
| Gráfica | integrada | dedicada |
| Disco libre | 20 GB | 40 GB, SSD |

Con WSL o una máquina virtual conviene un equipo con 16 GB de RAM y 8 núcleos, para dar unos 8 GB y 4 núcleos a Ubuntu.

## Más información

- [`docs/GUIA_WSL.md`](docs/GUIA_WSL.md): más información sobre el uso en Windows con WSL.
- [`docs/RVIZ2_Y_LIDAR.md`](docs/RVIZ2_Y_LIDAR.md): ver lo que percibe el robot y hacer que la cámara lo siga.
- [`docs/GUIA_INICIO.md`](docs/GUIA_INICIO.md): la misma instalación hecha a mano, comando a comando.
- [`ros2_ws/README.md`](ros2_ws/README.md): documentación técnica (tópicos, argumentos de arranque, validación y VirtualBox).

## Recursos de terceros

- El Tracer2 se ha adaptado del simulador [SocialTech-Gazebo](https://github.com/SocialTech-Challenge/SocialTech-Gazebo), con licencia BSD.
- Las mallas de las máquinas Haas y de las células SMC son modelos CAD de sus fabricantes, adaptados para la simulación en tiempo real.
- El logotipo del cartel es una marca registrada de Haas Automation.
