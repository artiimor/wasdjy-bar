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
    implicitHeight: col.implicitHeight
    implicitWidth: col.implicitWidth

    // fix for overlap

    Rectangle {
      anchors.fill: parent
      color: "transparent"
      border.color: entry.showButtons ? Theme.ui.border : "transparent"
      border.width: 1
      anchors.leftMargin: Theme.s(-3)
      anchors.rightMargin: Theme.s(-3)
      anchors.bottomMargin: Theme.s(-6)
      radius: Panel.globalRadius
      z: 1
    }

    ColumnLayout {
      id: col
      width: parent.width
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
