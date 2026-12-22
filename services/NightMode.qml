pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property int maxTemperature: 6000
  property int minTemperature: 1000
  property int nightTemperature: 4000
  property bool nightModeActive: false
  Process { id: setter }

  function toggleNightMode() {
    if (nightModeActive) {
      setter.command = ["hyprctl", "hyprsunset", "identity"];
      nightModeActive = false
    } else {
      setter.command = ["hyprctl", "hyprsunset", "temperature", nightTemperature];
      nightModeActive = true
    }
    setter.running = true
  }

  function changeTemperature(temperature) {
    console.log("FALE")
    console.log(temperature)
    nightTemperature = temperature
    if (nightModeActive) {
      setter.command = ["hyprctl", "hyprsunset", "temperature", nightTemperature];
      setter.running = true
    }
  }

  IpcHandler {
    target: "nightMode"
    function nightModeState(state: bool): void {
      if (nightModeActive !== state) {
        toggleNightMode()
      }
    }
  }

  function turnOffNightMode() {
    setter.command = ["hyprctl", "hyprsunset", "identity"];
    nightModeActive = false
    setter.running = true
  }

  function getIcon() {
    if (!nightModeActive) return "\u{F0594}";
    return "\u{F0599}";
  }
}
