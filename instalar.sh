#!/usr/bin/env bash
# Instala ROS 2 Jazzy, Gazebo y lo que necesita el simulador, y lo compila.
# Hace lo mismo que docs/GUIA_INICIO.md, pasos 1, 2 y 4. Se puede repetir sin problema.
set -eo pipefail
cd "$(dirname "$(readlink -f "$0")")"
trap 'echo; echo "ERROR: la instalación no ha terminado. Comprobad internet y el espacio libre, y volved a ejecutar ./instalar.sh"' ERR

. /etc/os-release
if [ "${UBUNTU_CODENAME:-}" != "noble" ]; then
    echo "Hace falta Ubuntu 24.04 (este sistema es: ${PRETTY_NAME:-desconocido})."; exit 1
fi
if [ "$(id -u)" -eq 0 ]; then
    echo "Ejecutad ./instalar.sh sin sudo: la contraseña se pide cuando hace falta."; exit 1
fi

echo "== 1/3  Repositorio de ROS 2 =="
sudo apt-get update
sudo apt-get install -y curl software-properties-common
sudo add-apt-repository -y universe
if ! dpkg -s ros2-apt-source >/dev/null 2>&1; then
    version=$(curl -fsSL -o /dev/null -w '%{url_effective}' https://github.com/ros-infrastructure/ros-apt-source/releases/latest | awk -F/ '{print $NF}')
    deb=$(mktemp --suffix=.deb)
    curl -fL -o "$deb" "https://github.com/ros-infrastructure/ros-apt-source/releases/download/${version}/ros2-apt-source_${version}.noble_all.deb"
    sudo dpkg -i "$deb"
    rm -f "$deb"
fi

echo "== 2/3  ROS 2 Jazzy y Gazebo (es la descarga más grande) =="
sudo apt-get update
sudo apt-get install -y python3-colcon-common-extensions ros-jazzy-desktop ros-jazzy-ros-gz ros-jazzy-xacro ros-jazzy-teleop-twist-keyboard

echo "== 3/3  Compilar el simulador =="
source /opt/ros/jazzy/setup.bash
cd ros2_ws
colcon build --symlink-install

echo
echo "Instalación terminada. Para arrancar el simulador:  ./arrancar.sh"
