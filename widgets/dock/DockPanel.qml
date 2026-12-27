import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick.Layouts
import qs.config
import qs.services.launcher
import qs.services
import QtQuick.Effects

Column {
  id: root
  spacing: Theme.spaceLg

  // Whether the dock is on screen. The squares close when it hides
  property bool open: true
  property string selectedAppId: ""

  readonly property var groups: Dock.getApplicationGroups()
  // Windows of the clicked app, only when there is something to choose
  readonly property var selectedWindows: {
    const windows = groups[selectedAppId] ?? []
    return windows.length > 1 ? windows : []
  }

  onOpenChanged: if (!open) selectedAppId = ""

  Row {
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: Theme.spaceMd
    visible: root.selectedWindows.length > 0

    Repeater {
      model: root.selectedWindows

      Rectangle {
        id: square
        required property var modelData // HyprlandToplevel

        width: Theme.s(140)
        height: width
        radius: Panel.globalRadius
        color: "transparent"
        border.width: 1
        border.color: squareHover.hovered ? Theme.ui.accent : Theme.ui.fg

        // preview
        Item {
          id: preview
          anchors.top: parent.top
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.bottom: title.top
          anchors.margins: Theme.spaceSm
          clip: true

          ScreencopyView {
            anchors.centerIn: parent
            captureSource: square.modelData.wayland
            live: true // TODO thought it wasd the render unfocussed but it is not. Need to fix it!
            constraintSize: Qt.size(preview.width, preview.height)
          }
        }

        Text {
          id: title
          anchors.left: parent.left
          anchors.right: parent.right
          anchors.bottom: parent.bottom
          anchors.margins: Theme.spaceMd
          text: square.modelData.title
          color: Theme.ui.fg
          elide: Text.ElideRight
          horizontalAlignment: Text.AlignHCenter
          font.family: Theme.textFont
          font.pointSize: Theme.fontSize * 0.8
        }

        MouseArea {
          anchors.fill: parent
          onClicked: function() {
            root.selectedAppId = ""
            Dock.focusWithoutWarp(square.modelData)
          }

          HoverHandler {
            id: squareHover
            cursorShape: Qt.PointingHandCursor
          }
        }
      }
    }
  }

  // The app icons
  Row {
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: Theme.spaceLg

    Repeater {
      // I hate fucking js
      // [{ appId, toplevels }, ...]
      model: Object.entries(root.groups)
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
          visible: slot.modelData.toplevels.length > 1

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
          // One window: go to it. Several: show (or hide) the squares
          onClicked: function() {
            if (slot.modelData.toplevels.length === 1) {
              root.selectedAppId = ""
              Dock.focusWithoutWarp(slot.modelData.toplevels[0])
            } else {
              root.selectedAppId = root.selectedAppId === slot.appId ? "" : slot.appId
            }
          }
          anchors.fill: parent

          HoverHandler {
            id: hover
            cursorShape: Qt.PointingHandCursor
          }
        }
      }
    }
  }
}
