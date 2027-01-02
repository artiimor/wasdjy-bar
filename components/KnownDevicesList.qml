import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.components
import qs.config
import qs.services

Repeater {
  id: root
  property var iconFunction: function(device) { return device.connected ? "" : "" }
  property var labelFunction: function(device) { return device.name }
  property var devices: []
  property var subtitleFunction: function(device) { return ""; }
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

      ListRow {
        Layout.leftMargin: Theme.spaceSm
        Layout.rightMargin: Theme.spaceSm
        icon: root.iconFunction(entry.modelData)
        label: root.labelFunction(entry.modelData)
        subtitle: root.subtitleFunction(entry.modelData) ?? ""
        highlighted: entry.modelData.connected
        iconColor: entry.modelData.connected ? Theme.ui.accent ?? "" : Theme.ui.fg ?? ""
        clickFunction: function() { entry.showButtons = !entry.showButtons }
      }

      RowLayout {
        visible: entry.showButtons
        SimpleSelectableRectangle {
          Layout.fillWidth: true
          Layout.leftMargin: Theme.spaceXs
          Layout.rightMargin: Theme.spaceXs
          text: I18n.tr("device.forget")
          clickFunction: function() { entry.modelData.forget() }
        }

        SimpleSelectableRectangle {
          Layout.fillWidth: true
          Layout.leftMargin: Theme.spaceXs
          Layout.rightMargin: Theme.spaceXs
          text: entry.modelData.connected ? I18n.tr("device.disconnect") : I18n.tr("device.connect")
          clickFunction: function() { root.toggleFunction(entry.modelData) }
        }
      }
    }
  }
}
