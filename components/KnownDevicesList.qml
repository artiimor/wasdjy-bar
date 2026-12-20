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

  ColumnLayout {
    id: entry
    property bool showButtons: false
    required property var modelData
    width: ListView.view.width
    spacing: Theme.s(4)

    // fix for overlap
    Layout.topMargin: Theme.s(-3)
    Layout.bottomMargin: Theme.s(3)

    Rectangle {
      anchors.fill: parent
      color: "transparent"
      border.color: entry.showButtons ? Theme.ui.border : "transparent"
      border.width: 1
      anchors.leftMargin: Theme.s(-3)
      anchors.rightMargin: Theme.s(-3)
      anchors.bottomMargin: Theme.s(-10)
      radius: Panel.globalRadius
      z: 1
    }

    SelectableRectangle {
      Layout.leftMargin: Theme.s(4)
      Layout.rightMargin: Theme.s(4)
      text1: entry.modelData.connected ? "" : ""
      text2: entry.modelData.name
      text3: root.subtitleFunction(entry.modelData)
      clickFunction: function() { entry.showButtons = !entry.showButtons }
    }

    RowLayout {
      visible: entry.showButtons
      SimpleSelectableRectangle {
        Layout.fillWidth: true
        Layout.leftMargin: Theme.s(4)
        Layout.rightMargin: Theme.s(2)
        text: "Forget"
        clickFunction: function() { entry.modelData.forget() }
      }

      SimpleSelectableRectangle {
        Layout.fillWidth: true
        Layout.leftMargin: Theme.s(2)
        Layout.rightMargin: Theme.s(4)
        text: entry.modelData.connected ? "Disconnect" : "Connect"
        clickFunction: function() { root.toggleFunction(entry.modelData) }
      }
    }
  }
}
