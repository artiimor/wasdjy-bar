import QtQuick
import Quickshell.Hyprland

Row {
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 20
    spacing: 10
    Repeater {
      model: Hyprland.workspaces
      Text {
        required property QtObject modelData
        text: modelData.id
        color: modelData.active ? "yellow" : "white"
        MouseArea {
          onClicked: modelData.activate()
        }
      }
    }
  }

