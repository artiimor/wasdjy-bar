# wasdjy-bar

Barra para Hyprland hecha con [Quickshell](https://quickshell.org). Arriba a la izquierda muestra los workspaces y en el centro una píldora que se transforma según lo que abras.

## Funcionalidad

| Elemento | Qué hace |
|---|---|
| Workspaces | Los de cada monitor. Clic para cambiar. |
| Batería | Nivel y estado de carga (solo si hay batería). |
| Brillo | Slider de brillo. |
| Audio | Slider de volumen de la salida por defecto. |
| Reloj | Hora. Clic para abrir el lanzador. |
| Bluetooth | Encender/apagar, buscar, emparejar, conectar y desconectar. |
| WiFi | Encender/apagar, escanear, conectar (pide contraseña WPA/WPA2/WPA3) y desconectar. |
| Notificaciones | Aviso de 5 s en la barra e historial (clic para descartar). El interruptor silencia los avisos, pero se siguen guardando. |
| Modo música | Pista actual, anterior/play/siguiente y visualizador. El botón lateral alterna entre barra y música. |
| Lanzador | Búsqueda difusa de aplicaciones. `↑`/`↓`, `Enter`, `Esc`. |
| Selector de temas | Miniaturas de los temas. `H`/`L`, `Enter`, `Esc`. |
| Menú de apagado | Bloquear, suspender, reiniciar, apagar y cerrar sesión. |

## Dependencias

| Paquete (Arch) | Para qué | Notas |
|---|---|---|
| `quickshell` | Ejecuta la barra (`qs`) | |
| `hyprland` | Workspaces, monitor activo y foco | No funciona en otros compositores. |
| `bluez` | Bluetooth | BlueZ es la pila Bluetooth de Linux. La barra habla con su servicio por D-Bus: `sudo systemctl enable --now bluetooth`. No hay diálogo de PIN. |
| `networkmanager` | WiFi | `sudo systemctl enable --now NetworkManager`. Solo usa el primer adaptador WiFi. |
| `pipewire` (+ `pipewire-pulse`, `wireplumber`) | Volumen y captura de audio para CAVA | |
| `cava` | Visualizador del modo música | Ver [CAVA](#cava). |
| `upower` | Batería | |
| `brightnessctl` | Cambiar el brillo | Ver [Brillo](#brillo). |
| `ttf-jetbrains-mono-nerd` | Iconos | Sin una Nerd Font se ven cuadrados. |
| `uwsm` | "Close session" (`uwsm stop`) | |
| `ghostty` | Abrir apps de terminal desde el lanzador | |
| `systemd` | Bloquear, suspender, reiniciar, apagar | El bloqueo necesita un bloqueador que escuche a `loginctl` (p. ej. `hypridle` + `hyprlock`). |
| `wasdjy-theme` | Listar y aplicar temas | Script de [wasdjy](#tema), no está en este repo. |

La música se controla por MPRIS, así que vale cualquier reproductor compatible. La barra actúa como servidor de notificaciones: no puede convivir con otro (`dunst`, `mako`, `swaync`).

### CAVA

[CAVA](https://github.com/karlstav/cava) analiza el audio y la barra dibuja su salida. Solo se ejecuta en modo música. Necesita el fichero `~/.config/cava/wasdjy`, que **no está en el repo**:

```ini
[general]
bars = 20
framerate = 30

[input]
method = pulse

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 100
channels = mono
```

`bars = 20` y `ascii_max_range = 100` deben coincidir con lo que espera `modules/Music.qml`.

### Brillo

La ruta del backlight está fija en `services/Bright.qml`: `/sys/class/backlight/amdgpu_bl1/`. En otro equipo, mira el nombre con `ls /sys/class/backlight` y cámbialo.

## Tema

Los colores se leen de `~/.config/themes/current/theme.json`, sección `ui`:

`bg`, `surface`, `fg`, `muted`, `accent`, `accent2`, `border`, `cyan`, `mint`, `launcherBg`, `launcherSel`

## Colaborar

### Estructura

| Carpeta | Qué va | Ejemplos |
|---|---|---|
| `components/` | UI reutilizable, sin saber de ninguna funcionalidad | `PopUpPanel`, `MultiOptionPanel`, `BarSection`, `IconSlider`, `SelectableRectangle`, `Pill` |
| `widgets/` | Piezas de una funcionalidad concreta | `AudioPanel`, `WifiSection`, `ThemePanel` |
| `modules/` | Vistas completas dentro de la píldora central | `Launcher`, `Music` |
| `services/` | Lógica y datos, sin UI | `Audio`, `Wifi`, `Panel` |
| `config/` | Configuración global | `Theme` |

`shell.qml` es el punto de entrada y monta todo lo anterior.

Todo es Quickshell, así que la pregunta para colocar un fichero es: ¿sabe de una funcionalidad (wifi, audio…)? Si no, va en `components/`; si solo tiene lógica, en `services/`.

### Criterios

- Si dos paneles repiten la misma UI, sácala a `components/`. Ejemplo: `IconSlider` lo usan `AudioPanel` y `BrightPanel`.
- Los colores salen de `Theme.ui` y el radio de `Panel.globalRadius`.
- Las carpetas se importan como `qs.<carpeta>`, p. ej. `import qs.components`.

### Pendiente

- Lista navegable por teclado común para el lanzador y el selector de temas. En el lanzador `H`/`J`/`K`/`L` no pueden navegar solas porque se escribe en el buscador.
- Lógica compartida en `components/Section.qml`.
- Código repetido en `widgets/Clock.qml`.

## Uso

```sh
make off    # apaga la barra instalada
make up     # arranca la de este repo
make on     # vuelve a arrancar la instalada
make sync   # copia este repo a ~/.config/quickshell
```

`make sync` usa `wasdjy-bar-sync`, que trabaja sobre el clon de `~/.local/share/wasdjy-bar`, no sobre la carpeta desde la que lo lances.

## IPC y atajos

```sh
qs ipc call panel toggle launcher    # también: themes, powermenu, audio, wifi, bluetooth, bright, notification
qs ipc call bartheme reload          # recargar colores
```

Ejemplo en Hyprland (Lua):

```lua
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("qs ipc call panel toggle launcher"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("qs ipc call panel toggle themes"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("qs ipc call panel toggle powermenu"))
```

Al probar con `make up`, añade `-p .` a las llamadas `qs ipc`.
