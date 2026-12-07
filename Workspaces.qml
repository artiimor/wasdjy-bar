import QtQuick
import Quickshell.Hyprland

Row {
    spacing: 10
    Repeater {
      model: Hyprland.workspaces
      Text {
        required property HyprlandWorkspace modelData
        text: modelData.id
        color: modelData.active ?  Theme.accent : Theme.fg
        MouseArea {
          onClicked: modelData.activate()
          anchors.fill: parent
        }
      }
    }
  }

