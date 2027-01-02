pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: powerMenu

  property bool locked: false

  function lock() {
    Quickshell.execDetached(["loginctl", "lock-session"])
  }

  function suspend() {
    systemctlFunction("suspend")
  }

  function turnOff() {
    systemctlFunction("poweroff")
  }

  function reboot() {
    systemctlFunction("reboot")
  }

  function systemctlFunction(order) {
    Quickshell.execDetached(["systemctl", order])
  }

  function closeSession() {
    // Check for uwsm
    Quickshell.execDetached(["sh", "-c", `
      if systemctl --user is-active --quiet 'wayland-wm@*.service' && command -v uwsm >/dev/null; then
        exec uwsm stop
      fi
      hyprctl dispatch 'hl.dsp.exit()' | grep -qx ok || hyprctl dispatch exit
    `])
  }


  IpcHandler {
    target: "lock"
    function lock(): void { locked = true }
  }
}
