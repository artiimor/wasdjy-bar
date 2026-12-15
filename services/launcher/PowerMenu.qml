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
    Quickshell.execDetached(["uwsm", "stop"])
  }


  IpcHandler {
    target: "lock"
    function lock(): void { locked = true }
  }
}
