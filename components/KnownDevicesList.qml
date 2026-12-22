import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.components
import qs.config
import qs.services

Repeater {
  id: root
  property var devices: []
  property var subtitleFunction: function(device) { return; }
  property var toggleFunction: function(device) { return; }

  model: ScriptModel { values: root.devices }

  Item {
    id: entry
    property bool showButtons: false
    required property var modelData
    Layout.fillWidth: true
    implicitHeight: col.implicitHeight + Theme.spaceMd
    implicitWidth: col.implicitWidth + 2 * Theme.spaceSm

    // The border is drawn on the delegate's own bounds; the content is inset
    // inside it (no negative margins).
    Rectangle {
      anchors.fill: parent
      color: "transparent"
      border.color: entry.showButtons ? Theme.ui.border : "transparent"
      border.width: 1
      radius: Panel.globalRadius
      z: 1
    }

    ColumnLayout {
      id: col
      anchors.top: parent.top
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.leftMargin: Theme.spaceSm
      anchors.rightMargin: Theme.spaceSm
      spacing: Theme.spaceSm

      SelectableRectangle {
        Layout.leftMargin: Theme.spaceSm
        Layout.rightMargin: Theme.spaceSm
        text1: entry.modelData.connected ? "" : ""
        text2: entry.modelData.name
        text3: root.subtitleFunction(entry.modelData)
        clickFunction: function() { entry.showButtons = !entry.showButtons }
      }

      RowLayout {
        visible: entry.showButtons
        SimpleSelectableRectangle {
          Layout.fillWidth: true
          Layout.leftMargin: Theme.spaceXs
          Layout.rightMargin: Theme.spaceXs
          text: "Forget"
          clickFunction: function() { entry.modelData.forget() }
        }

        SimpleSelectableRectangle {
          Layout.fillWidth: true
          Layout.leftMargin: Theme.spaceXs
          Layout.rightMargin: Theme.spaceXs
          text: entry.modelData.connected ? "Disconnect" : "Connect"
          clickFunction: function() { root.toggleFunction(entry.modelData) }
        }
      }
    }
  }
}
