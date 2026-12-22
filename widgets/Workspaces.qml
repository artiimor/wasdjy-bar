import QtQuick
import Quickshell
import Quickshell.Hyprland
import QtQuick.Layouts
import qs.config

Row {
  id: root
  spacing: Theme.spaceLg
  readonly property HyprlandMonitor monitor: Hyprland.monitorFor(QsWindow.window?.screen)

  Repeater {
    model: Hyprland.workspaces.values.filter(w => w.monitor === root.monitor)
    Item {
      id: row
      required property HyprlandWorkspace modelData
      implicitWidth: text.implicitWidth
      implicitHeight: text.implicitHeight

      Text {
        font.pointSize: Theme.fontSize
        font.family: Theme.textFont
        id: text
        text: modelData.id % 10
        color: modelData.focused ?  Theme.ui.accent ?? "" : Theme.ui.fg ?? ""
        MouseArea {
          onClicked: modelData.activate()
          anchors.fill: parent
        }
      }

      Rectangle {
        visible: modelData.focused
        color: Theme.ui.accent ?? ""
        width: text.width
        height: 1
        anchors.bottom: text.bottom
        anchors.bottomMargin: Theme.spaceMd
      }
    }
  }
}
