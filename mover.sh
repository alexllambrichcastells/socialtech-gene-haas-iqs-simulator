#!/usr/bin/env bash
# Mueve el Tracer2 con el teclado. El simulador tiene que estar en marcha (./arrancar.sh) en otra terminal.
if [ ! -f /opt/ros/jazzy/setup.bash ]; then
    echo "Falta instalar el simulador. Ejecutad antes:  ./instalar.sh"; exit 1
fi
source /opt/ros/jazzy/setup.bash
exec ros2 run teleop_twist_keyboard teleop_twist_keyboard
