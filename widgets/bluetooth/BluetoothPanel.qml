import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import QtQuick.Controls
import qs.components
import qs.config

MultiOptionPanel {
  visible_name: "bluetooth"
  enabledCheck: BluetoothService.active
  changingFunction: function() { BluetoothService.onOffBluetooth() }
  SelectableRectangle {
    text1: BluetoothService.discovering ? "Stop discovering" : "Start discovering"
    clickFunction: function() { BluetoothService.changeDiscoverState() }
  }

  Repeater {
    model: ScriptModel { values: BluetoothService.paired_devices }

    ColumnLayout {
      id: entry
      property bool showButtons: false
      required property var modelData
      width: ListView.view.width
      spacing: 4
      // fix for overlap
      Layout.topMargin: -3
      Layout.bottomMargin: 3


      Rectangle {
        anchors.fill: parent
        color: "transparent"
        border.color: entry.showButtons? Theme.ui.border : "transparent"
        border.width: 1
        anchors.leftMargin: -3
        anchors.rightMargin: -3
        anchors.bottomMargin: -10
        radius: Panel.globalRadius
        z: 1
      }

      SelectableRectangle {
        text1: modelData.connected ? "\uf0c1" : ""
        text2: modelData.name
        text3: BluetoothService.getBatteryLevelText(modelData)
        clickFunction: function() { entry.showButtons = !entry.showButtons }
      }

      RowLayout {
        visible: entry.showButtons
        SimpleSelectableRectangle {
          Layout.fillWidth: true

          Layout.leftMargin: 4
          Layout.rightMargin: 2
          text: "Forget"
          clickFunction: function() { modelData.forget() }
        }

        SimpleSelectableRectangle {
          Layout.fillWidth: true
          Layout.leftMargin: 2
          Layout.rightMargin: 4
          text: modelData.connected? "Disconnect" : "Connect"
          clickFunction: function() { BluetoothService.toggleDevice(modelData) }
        }
      }
    }
  }

  Rectangle {
    z: 100
    anchors.leftMargin: -3
    anchors.rightMargin: -3

    Layout.fillWidth: true
    color: "transparent"
    border.color: Theme.ui.border
    border.width: 1
    anchors.left: parent.left
    anchors.right: parent.right
    Layout.preferredHeight: bluetoothList.height

    ListView {
      z: -1
      leftMargin: 4
      topMargin: 4
      bottomMargin: 9
      id: bluetoothList
      width: parent.width - 4
      height: Math.min(contentHeight, 300)
      clip: true
      spacing: 8

      model: ScriptModel{ values: BluetoothService.discovered_devices }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }

      delegate: ColumnLayout {
        id: entry
        required property var modelData
        width: ListView.view.width
        spacing: 4

        SelectableRectangle {
          text1: modelData.connected? "\uf0c1" : ""
          text2: modelData.name
          text3: BluetoothService.getBatteryLevelText(modelData)
          clickFunction: function() {
            BluetoothService.toggleDevice(entry.modelData)
          }
        }
      }
    }
  }
}
