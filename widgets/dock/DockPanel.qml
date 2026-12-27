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
    // I hate fucking js
    // [{ appId, toplevels }, ...]
    model: Object.entries(Dock.getApplicationGroups())
      .map(([appId, toplevels]) => ({ appId, toplevels }))

    // The slot widens with the zoom, pushing the neighbours aside
    Item {
      id: slot
      required property var modelData
      readonly property string appId: modelData.appId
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
        property var icon: Dock.getDesktopEntryFromTopLevel(slot.appId)?.icon ?? ""

        anchors.centerIn: parent
        width: slot.size
        height: slot.size

        // Twice the size so it looks good when zoomed
        sourceSize: Qt.size(slot.size * 2, slot.size * 2)
        fillMode: Image.PreserveAspectFit
        source: Quickshell.iconPath(icon, true)
        scale: slot.zoom

        Behavior on saturation {
          NumberAnimation { duration: 220 }
        }

        layer.enabled: true
        layer.textureSize: sourceSize
        layer.smooth: true
        layer.effect: MultiEffect {
          saturation: appImage.saturation
          colorization: 0.2
          colorizationColor: Theme.ui.fg
        }
      }

      Rectangle {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        width: Math.max(height, count.implicitWidth + Theme.spaceSm * 2)
        height: count.implicitHeight
        radius: height / 2
        color: Theme.ui.accent

        Text {
          id: count
          anchors.centerIn: parent
          text: slot.modelData.toplevels.length
          color: Theme.ui.bg
          font.family: Theme.textFont
          font.pointSize: Theme.fontSize * 0.8
          font.bold: true
        }
      }

      MouseArea {
        onClicked: function() { Dock.focusWithoutWarp(slot.modelData.toplevels[0]) }
        anchors.fill: parent

        HoverHandler {
          id: hover
          cursorShape: Qt.PointingHandCursor
        }
      }
    }
  }
}
