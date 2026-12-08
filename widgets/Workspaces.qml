import QtQuick
import Quickshell.Hyprland
import qs.config

Row {
    spacing: 10
    Repeater {
      model: Hyprland.workspaces
      Text {
        required property HyprlandWorkspace modelData
        text: modelData.id
        color: modelData.active ?  Theme.ui.accent : Theme.ui.fg
        MouseArea {
          onClicked: modelData.activate()
          anchors.fill: parent
        }
      }
    }
  }

