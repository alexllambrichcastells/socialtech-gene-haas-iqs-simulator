# Usar el simulador en Windows con WSL

WSL 2 ejecuta Ubuntu dentro de Windows y muestra sus ventanas como una más del escritorio. Hace falta Windows 11, o Windows 10 actualizado (22H2).

## 1. Instalar Ubuntu 24.04

En **PowerShell** como administrador:

```powershell
wsl --install -d Ubuntu-24.04
```

Reiniciad si lo pide, abrid **Ubuntu 24.04** desde el menú Inicio y cread usuario y contraseña. Si ya teníais WSL, actualizadlo:

```powershell
wsl --update
wsl --shutdown
```

`wsl -l -v` debe mostrar `Ubuntu-24.04` con `VERSION 2`.

## 2. Instalar y arrancar el simulador

Desde la terminal de **Ubuntu**, seguid [los pasos del README para Windows](../README.md#cómo-iniciarlo-en-windows-con-wsl), con un detalle: clonad el repositorio en la carpeta personal de Ubuntu (`cd ~`), no en `/mnt/c/...`, que es mucho más lenta.

## 3. Mover el robot y la cámara

- **Robot:** abrid una segunda terminal de Ubuntu 24.04 y seguid el [paso 4](../README.md#cómo-iniciarlo-en-windows-con-wsl). Las teclas están en el [README](../README.md#teclas-para-mover-el-robot).
- **Cámara y RViz2:** igual que en Ubuntu, ver [RViz2, LiDAR y cámara](RVIZ2_Y_LIDAR.md). Con touchpad, girad la vista con `Mayús` + botón izquierdo.

## Si algo falla

- **La ventana sale negra, parpadea o se cierra sola.** El driver gráfico de WSL no siempre se entiende con Gazebo. Arrancad sin GPU:

  ```bash
  ./arrancar.sh gui_software:=true
  ```

- **RViz2 también falla.** `gui_software` solo afecta a Gazebo. Para abrir las dos ventanas sin GPU:

  ```bash
  LIBGL_ALWAYS_SOFTWARE=1 ./arrancar.sh rviz:=true
  ```

- **No se abre ninguna ventana** (`could not connect to display`). En PowerShell, `wsl --update` y `wsl --shutdown`, y volved a abrir Ubuntu. `echo $DISPLAY` debe mostrar algo, normalmente `:0`.
- **La ventana sale gris, sin el taller, o se cerró la terminal sin `Ctrl+C`.** En PowerShell, `wsl --shutdown` cierra todo lo que haya quedado abierto (también cualquier otro programa de WSL).
- **Se queda sin memoria.** WSL usa por defecto la mitad de la RAM. Se puede ampliar en `C:\Users\<usuario>\.wslconfig` (`[wsl2]` y `memory=8GB`, por ejemplo), seguido de `wsl --shutdown`.
