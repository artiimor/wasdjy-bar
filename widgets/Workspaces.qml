import QtQuick
import Quickshell
import Quickshell.Hyprland
import QtQuick.Layouts
import qs.config

Row {
  id: root
  spacing: 10
  readonly property HyprlandMonitor monitor: Hyprland.monitorFor(QsWindow.window?.screen)

  Repeater {
    model: Hyprland.workspaces.values.filter(w => w.monitor === root.monitor)
    ColumnLayout {
      id: row
      anchors.margins: 16
      spacing: 8
      Layout.preferredWidth: 14
      Layout.preferredHeight: 10
      required property HyprlandWorkspace modelData

      Text {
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
        color: modelData.focused ?  Theme.ui.accent ?? "" : Theme.ui.fg ?? ""
        width: text.width
        height: 1
        Layout.topMargin: -15
      }
    }
  }
}

