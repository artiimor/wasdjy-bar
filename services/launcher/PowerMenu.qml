pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: powerMenu

  function lock() {
    Quickshell.execDetached(["loginctl", "lock-session"])
  }

  function suspend() {
    systemctlFunction("suspend")
  }

  function restart() {
    systemctlFunction("reboot")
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
}
