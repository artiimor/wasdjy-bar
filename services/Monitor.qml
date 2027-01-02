import QtQuick
import Quickshell
import Quickshell.Io

// An external monitor, controlled with ddcutil
QtObject {
  id: root
  property string name
  property string bus
  property real value: 0
  property int max: 100

  function set(v) {
    value = v
    delay.restart()
  }

  function read() {
    reader.running = true
  }

  // ddcutil is slow: only send the value when the slider stops
  property Timer delay: Timer {
    interval: 300
    onTriggered: Quickshell.execDetached(["ddcutil", "--bus", root.bus, "setvcp", "10", String(Math.round(root.value * root.max))])
  }

  property Process reader: Process {
    command: ["ddcutil", "--bus", root.bus, "--brief", "getvcp", "10"]
    stdout: StdioCollector {
      onStreamFinished: {
        const [, , , current, max] = text.trim().split(" ") // VCP 10 C current max
        if (!max) return
        root.max = parseInt(max, 10)
        root.value = parseInt(current, 10) / root.max
      }
    }
  }
}
