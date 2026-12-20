#!/usr/bin/env bash
# Arranca Gazebo con el taller y el Tracer2. Admite los argumentos del launch, por ejemplo:  ./arrancar.sh rviz:=true
cd "$(dirname "$(readlink -f "$0")")/ros2_ws" || exit 1
if [ ! -f /opt/ros/jazzy/setup.bash ] || [ ! -f install/setup.bash ]; then
    echo "Falta instalar el simulador. Ejecutad antes:  ./instalar.sh"; exit 1
fi
source /opt/ros/jazzy/setup.bash
source install/setup.bash
exec ros2 launch gene_haas_bringup gene_haas_tracer2.launch.py "$@"
