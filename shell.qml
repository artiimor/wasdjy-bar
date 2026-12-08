import Quickshell
import qs.components
import qs.widgets
import qs.widgets.audio
import qs.widgets.bluetooth
import qs.widgets.wifi

PanelWindow {
  id: toplevel

  anchors { top: true; left: true; right: true }
  implicitHeight: 30
  color: "white"
  margins.top: 10

  Pill {
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.leftMargin: 5
    anchors.left: parent.left
    Workspaces {}
  }

  Pill {
    anchors.centerIn: parent

    AudioSection {}
    BluetoothSection {}
    WifiSection {}
  }

  Pill {
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    anchors.right: parent.right
    anchors.rightMargin: 5

    Clock {}
  }

  // Workspaces {
  //   anchors.left: parent.left
  //   anchors.verticalCenter: parent.verticalCenter
  //   anchors.leftMargin: 20
  // }
}
