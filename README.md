# wasdjy-bar

A shell for Hyprland built with [Quickshell](https://quickshell.org): bar, wallpaper, notifications, launcher and lock screen. Workspaces sit at the top left, status icons at the top right, and a pill in the centre morphs into whatever you open.

![The bar](screenshots/bar.png)

**wasdjy-bar is part of [wasdjy](https://github.com/artiimor/wasdjy)**, a CachyOS ricing setup: it is the bar that wasdjy installs, and it relies on some of its scripts and themes (see [Theming](#theming)).

## How I used AI

Most of this code is written by hand. I used AI ([Claude Code](https://claude.com/claude-code)):

- As a documentation search engine.
- For a few scoped code refactors.
- For the system tray menu (`TrayPanel`).
- For the translations.
- For multi monitor bright control. I did the laptop integrated one

This README was also written with AI.

## Screenshots

**Launcher**

![Launcher](screenshots/launcher.png)

**Theme selector**

![Theme selector](screenshots/themes.png)

| Power menu | Audio panel |
|---|---|
| ![Power menu](screenshots/powermenu.png) | ![Audio panel](screenshots/audio.png) |

| Wi-Fi | Bluetooth |
|---|---|
| ![Wi-Fi panel](screenshots/wifi.png) | ![Bluetooth panel](screenshots/bluetooth.png) |

### Themes

The bar, the terminal, Yazi and Neovim follow the active theme: light or dark, with rounded or square corners.

| | Square | Rounded |
|---|---|---|
| **Dark** | ![Catppuccin Mocha](screenshots/dark-square.png) Catppuccin Mocha | ![Gruvbox](screenshots/dark-rounded.png) Gruvbox |
| **Light** | ![Catppuccin Latte](screenshots/light-square.png) Catppuccin Latte | ![Classic Terminal](screenshots/light-rounded.png) Classic Terminal |

## Features

| Element | What it does |
|---|---|
| Workspaces | The ones on each monitor. Click to switch. |
| System tray | Behind an arrow, next to the status icons. Click an icon to activate the app; right-click for its menu, drawn with the theme's colours and corners, with submenus, checkboxes and radio buttons. |
| Dock | Apps of the current workspace. Appears when the pointer touches the bottom edge. With several windows of an app, click it to pick one from live previews. |
| Battery | Level and charging state (only if there is a battery). |
| Brightness | Brightness slider (external monitors behind the arrow), plus night light toggle and colour temperature slider. |
| Audio | Volume of the default output. The arrow expands every output: click a name to make it the default, or set its volume. |
| Clock | Time. Click to open the launcher. |
| Bluetooth | Turn on/off, scan, pair, connect, disconnect and forget. Says so when there is no adapter, it is off or there are no devices. |
| Wi-Fi | Turn on/off, scan, connect (asks for the WPA/WPA2/WPA3 password), disconnect and forget. Says so when there is no adapter, it is off or there are no networks. |
| Notifications | 5 s popup in the bar (click to open) and a history (click to open, right-click to dismiss, the bin clears it all). The switch silences the popups, but notifications are still stored. |
| Music mode | Current track, previous/play/next and a visualizer. The button next to the clock toggles between clock and music. |
| Launcher | Fuzzy application search. `↑`/`↓`, `Enter`, `Esc`. |
| Theme selector | Theme thumbnails. `H`/`L`, `Enter`, `Esc`. |
| Power menu | Lock, suspend, restart, turn off and close session. `↑`/`↓`, `Enter`, `Esc`. |
| Keybindings help | Searchable list of your Hyprland shortcuts. See [Keybindings help](#keybindings-help). |
| File manager | [Yazi](https://yazi-rs.github.io) embedded in the centre pill. Closes when you quit Yazi. |
| Wallpaper | Draws the wallpaper of the active theme on every monitor. |
| Lock screen | Clock, date, user and password field, authenticated through PAM. |

Changing the volume or the brightness (e.g. with media keys) opens the matching panel for a moment.

The interface is in Spanish if the system language is Spanish (`LANG`), and in English otherwise. The texts live in `translations/`.

## Dependencies

| Package (Arch) | Used for | Notes |
|---|---|---|
| `quickshell` | Runs the bar (`qs`) | |
| `hyprland` | Workspaces, focused monitor and focus grab | Does not work on other compositors. The dock needs the Lua config to focus windows. |
| `qmltermwidget` | Embedded terminal for the file manager | The shell does not load without it. See [Theming](#theming) for its colour schemes. |
| `yazi` | File manager | Expected at `/usr/bin/yazi`. |
| `bluez` | Bluetooth | `sudo systemctl enable --now bluetooth`. There is no PIN dialog. |
| `networkmanager` | Wi-Fi | `sudo systemctl enable --now NetworkManager`. Only the first Wi-Fi adapter is used. |
| `pipewire` (+ `pipewire-pulse`, `wireplumber`) | Volume and audio capture for CAVA | |
| `cava` | Music mode visualizer | See [CAVA](#cava). |
| `upower` | Battery | |
| `brightnessctl` | Setting the brightness | See [Brightness](#brightness). |
| `ddcutil` | Brightness of external monitors | Optional. |
| `hyprsunset` | Night light | Must be running. |
| `ttf-jetbrains-mono-nerd` | Icons | Without a Nerd Font they show up as boxes. |
| `otf-geist-mono-nerd` | Text font (`GeistMono Nerd Font`) | Change it in `config/Theme.qml`. |
| `uwsm` | "Close session" (`uwsm stop`) | Optional. Without a uwsm session, Hyprland exits directly. |
| `ghostty` | Terminal apps opened from the launcher | |
| `systemd` | Lock, suspend, restart, turn off | See [Lock screen](#lock-screen). |
| `wasdjy-theme`, `wasdjy-background` | Listing and applying themes, finding the wallpaper | Scripts from [wasdjy](https://github.com/artiimor/wasdjy), not in this repo. |

Music is controlled over MPRIS, so any compatible player works. The bar is a notification server: it cannot run alongside another one (`dunst`, `mako`, `swaync`).

### CAVA

[CAVA](https://github.com/karlstav/cava) analyses the audio and the bar draws its output. It only runs in music mode. It needs the file `~/.config/cava/wasdjy`, which is **not in this repo**:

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

`bars = 20` and `ascii_max_range = 100` must match what `modules/Music.qml` expects.

### Brightness

Screens are detected automatically, nothing to configure:

- **Internal screen:** the backlight in `/sys/class/backlight`, set with `brightnessctl`.
- **External monitors:** DDC/CI through `ddcutil` (optional). The monitor must support it (some have it disabled in their own menu) and your user needs access to `/dev/i2c-*`: if `ddcutil detect` fails without `sudo`, check [its permissions guide](https://www.ddcutil.com/i2c_permissions/).

The arrow in the panel shows a slider for each external monitor. Monitors are detected when the bar starts: restart it after plugging one in.

### Keybindings help

The list is read from `~/.config/hypr/binds.txt`, which is **not in this repo**. One shortcut per line, with at least five columns separated by `|`:

```
# id | keys | description | options | action
close | SUPER + W | Close window | | hl.dsp.window.close()
```

Only the keys and the description are shown. Lines starting with `#` and shortcuts with an empty description are skipped.

### Lock screen

"Lock" runs `loginctl lock-session`, so something has to listen for it and call the bar. With `hypridle`:

```ini
general {
    lock_cmd = qs ipc call lock lock || pidof hyprlock || hyprlock
    before_sleep_cmd = loginctl lock-session
}
```

`hyprlock` is only a fallback for when the bar is not running. To be able to relaunch the bar if it dies while locked, enable `allow_session_lock_restore` in Hyprland.

## Theming

Colours are read from the `ui` section of `~/.config/themes/current/theme.json`:

`bg`, `surface`, `fg`, `muted`, `accent`, `accent2`, `accentDim`, `red`, `border`, `launcherBg`, `launcherSel`

`~/.config/themes/current` is a symlink to the active theme folder. The embedded terminal uses the QMLTermWidget colour scheme with the same name as that folder; wasdjy ships them in its `wasdjy-qmltermwidget` package.

The corner radius of the panels is read from `~/.config/themes/current/quickshell_config.json`, and defaults to 8 (scaled) if the file is missing:

```json
{ "borderRadius": 8 }
```

## Usage

Try it straight from a clone:

```sh
qs -p .
```

The Makefile is meant for a wasdjy install, where the bar lives in `~/.config/quickshell`:

```sh
make off    # stop the installed bar
make up     # run the one in this repo, in the foreground
make on     # start the installed one again
make sync   # install the bar into ~/.config/quickshell
```

`make sync` calls `wasdjy-bar-sync`, which pulls and copies the clone in `~/.local/share/wasdjy-bar`, not the folder you run it from.

## IPC and keybindings

```sh
qs ipc call panel toggle launcher    # also: themes, powermenu, yazi, audio, wifi, bluetooth, bright, notification, binds
qs ipc call lock lock                # lock the screen
qs ipc call nightMode nightModeState true    # night light on/off
qs ipc call bartheme reload          # reload colours and wallpaper
```

Hyprland example (Lua):

```lua
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("qs ipc call panel toggle launcher"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("qs ipc call panel toggle themes"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("qs ipc call panel toggle powermenu"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("qs ipc call panel toggle yazi"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("qs ipc call panel toggle binds"))
```

When testing with `make up`, add `-p .` to the `qs ipc` calls.

## Contributing

### Layout

| Folder | What goes there | Examples |
|---|---|---|
| `components/` | Reusable UI that knows nothing about any feature | `PopUpPanel`, `MultiOptionPanel`, `ListRow`, `BarSection`, `IconSlider`, `SelectableRectangle`, `Pill` |
| `widgets/` | Pieces of a specific feature | `AudioPanel`, `WifiSection`, `ThemePanel`, `TrayPanel` |
| `modules/` | Full views, such as those inside the centre pill | `Launcher`, `Music` |
| `services/` | Logic and data, no UI | `Audio`, `Wifi`, `Panel` |
| `config/` | Global configuration | `Theme` |

`shell.qml` is the entry point and assembles all of the above.

Everything is Quickshell, so the question when placing a file is: does it know about a feature (Wi-Fi, audio…)? If not, it goes in `components/`; if it is only logic, in `services/`.

### Guidelines

- If two panels repeat the same UI, move it to `components/`. Example: `IconSlider` is used by both `AudioPanel` and `BrightPanel`.
- Colours come from `Theme.ui` and the radius from `Panel.globalRadius`.
- Folders are imported as `qs.<folder>`, e.g. `import qs.components`.

### To do

- A common keyboard-navigable list for the launcher and the theme selector. In the launcher `H`/`J`/`K`/`L` cannot navigate on their own because you are typing in the search box.
- Shared logic in `components/Section.qml`.
- Duplicated code in `widgets/Clock.qml`.
