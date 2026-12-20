# RViz2, LiDAR y cámara

## Ver lo que percibe el robot

Gazebo muestra el taller en 3D. Para ver además lo que detecta el robot, arrancad el simulador también con RViz2:

```bash
./arrancar.sh rviz:=true
```

En RViz2, los puntos rojos son las lecturas del LiDAR y las flechas, la odometría. La vista sigue al robot.

## Mover la vista con el ratón

| Acción | Gazebo | RViz2 |
|---|---|---|
| Zoom | rueda, o arrastrar arriba/abajo con el botón derecho | rueda, o arrastrar arriba/abajo con el botón derecho |
| Desplazar | arrastrar con el botón izquierdo | arrastrar con la rueda pulsada |
| Girar | arrastrar con la rueda pulsada, o `Mayús` + botón izquierdo | arrastrar con el botón izquierdo |

Si perdéis la vista en RViz2, pulsad **Zero** en el panel **Views**.

## Seguir al robot con la cámara

Para que Gazebo siga al robot: clic derecho sobre el Tracer2 → **Follow Options** → **Follow**. Mientras lo sigue, no mováis la cámara con el ratón. Para dejar de seguirlo, en otra terminal:

```bash
source /opt/ros/jazzy/setup.bash
gz service -s /gui/follow --reqtype gz.msgs.StringMsg --reptype gz.msgs.Boolean --timeout 5000 --req 'data: ""'
```

## Qué detecta el LiDAR

El LiDAR mide en un plano horizontal a unos 20 cm del suelo, en los 180° de delante del robot. Detecta paredes, pilares, máquinas y patas de mesas y sillas; no ve lo que está solo por encima de ese plano, como los tableros.

- RViz2 no dibuja el plano del taller, solo los puntos detectados. Desde el punto 1 aparecen puntos lejanos: son de la sala de máquinas, vista a través de la puerta.
- El tabique de vidrio se detecta como una pared. Un LiDAR real puede atravesar el vidrio o dar lecturas irregulares.
