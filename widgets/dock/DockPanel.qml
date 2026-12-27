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

    // The slot widens with the zoom, pushing the neighbours aside
    Item {
      id: slot
      required property HyprlandToplevel modelData
      readonly property var entry: Dock.getDesktopEntryFromTopLevel(modelData)
      readonly property int size: Math.round(Theme.fontSize * 3)
      property real zoom: hover.hovered ? 1.35 : 1.0

      width: size * zoom
      height: size

      Behavior on zoom {
        NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
      }

      Image {
        id: appImage
        property real saturation: hover.hovered ? 1.0 : -1.0

        anchors.centerIn: parent
        width: slot.size
        height: slot.size

        // Twice the size so it looks good when zoomed
        sourceSize: Qt.size(slot.size * 2, slot.size * 2)
        fillMode: Image.PreserveAspectFit
        source: Quickshell.iconPath(slot.entry?.icon ?? "", true)
        scale: slot.zoom

        Behavior on saturation {
          NumberAnimation { duration: 220 }
        }

        layer.enabled: true
        layer.textureSize: sourceSize
        layer.smooth: true
        layer.effect: MultiEffect {
          saturation: appImage.saturation
          colorization: 0.6
          colorizationColor: Theme.ui.fg
        }
      }

      MouseArea {
        onClicked: function() { Dock.focusWithoutWarp(slot.modelData) }
        anchors.fill: parent

        HoverHandler {
          id: hover
          cursorShape: Qt.PointingHandCursor
        }
      }
    }
  }
}
