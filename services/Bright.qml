pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property string device: "" // internal screen, empty on a desktop PC
  property int maxBright: 0
  property int actualBright: 0
  property var monitors: [] // external screens
  property bool showAllDisplays: false
  Process { id: setter }

  Process {
    running: true
    command: ["ls", "/sys/class/backlight"]
    stdout: StdioCollector {
      onStreamFinished: root.device = text.split("\n")[0]
    }
  }

  Process {
    running: true
    command: ["ddcutil", "detect", "--brief"]
    stdout: StdioCollector {
      onStreamFinished: {
        // Laptop screens show up as "Invalid display" and are skipped
        root.monitors = text.split("\n\n").filter(block => block.startsWith("Display")).map(block => {
          const monitor = monitorComponent.createObject(root, {
            bus: block.match(/i2c-(\d+)/)[1],
            name: block.match(/Monitor:\s*[^:]*:([^:]*)/)?.[1] || "Monitor"
          })
          monitor.read()
          return monitor
        })
      }
    }
  }

  Component { id: monitorComponent; Monitor {} }

  FileView {
    id: maxBright
    path: root.device ? "/sys/class/backlight/" + root.device + "/max_brightness" : ""
    blockLoading: true
    onLoaded: {
      try {
        root.maxBright = parseInt(text(), 10);
      } catch (e) {
        console.warn("error with max bright:", e);
      }
    }
  }

  FileView {
    id: actualBright
    path: root.device ? "/sys/class/backlight/" + root.device + "/actual_brightness" : ""
    watchChanges: true
    onFileChanged: reload()
    onLoaded: {
      try {
        root.actualBright = parseInt(text(), 10);
      } catch (e) {
        console.warn("error with actual bright:", e);
      }
    }
  }

  // Without internal screen the main slider is the first monitor
  function getActualBright() {
    if (!root.device) return root.monitors[0]?.value ?? 0;
    if (root.maxBright <= 0) return 0;
    return root.actualBright / root.maxBright;
  }

  function getIcon(bright = getActualBright()) {
    if (bright <= 0.33) return "\u{f00de}"
    if (bright <= 0.66) return "\u{f00df}"
    return "\u{f00e0}"
  }

  function setBrightByPercentaje(brightPercentaje) {
    if (!root.device) {
      root.monitors[0]?.set(brightPercentaje)
      return
    }
    setter.command = ["brightnessctl", "-d", root.device, "set", Math.round(brightPercentaje * 100) + "%"];
    setter.running = true
  }
}
