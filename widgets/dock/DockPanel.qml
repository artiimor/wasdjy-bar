import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick.Layouts
import qs.config
import qs.services.launcher
import qs.services
import QtQuick.Effects

Row {
  id: root
  spacing: Theme.spaceLg

  Repeater {
    model: Dock.getTopLevelsInActiveWorkspace()

    Image {
      required property HyprlandToplevel modelData
      readonly property var entry: Dock.getDesktopEntryFromTopLevel(modelData)
      readonly property int size: Math.round(Theme.fontSize * 3)

      Layout.preferredWidth: size
      Layout.preferredHeight: size
      sourceSize: Qt.size(size, size)
      fillMode: Image.PreserveAspectFit
      visible: imagePath != undefined
      source: Quickshell.iconPath(entry?.icon ?? "", true)

      layer.enabled: true
      layer.effect: MultiEffect {
        saturation: -1.0
        colorization: 0.6
        colorizationColor: Theme.ui.fg
      }

      MouseArea {
        onClicked: function() { Dock.focusWithoutWarp(modelData) }
        anchors.fill: parent

        HoverHandler {
          cursorShape: Qt.PointingHandCursor
        }
      }
    }
  }
}
