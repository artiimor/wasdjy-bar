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

  KnownDevicesList {
    devices: BluetoothService.paired_devices
    subtitleFunction: function(device) { return BluetoothService.getBatteryLevelText(device) }
    toggleFunction: function(device) { BluetoothService.toggleDevice(device) }
  }

  Rectangle {
    z: 1
    anchors.leftMargin: Theme.s(-3)
    anchors.rightMargin: Theme.s(-3)
    radius: Panel.globalRadius
    Layout.fillWidth: true
    color: "transparent"
    border.color: Theme.ui.border
    border.width: 1
    anchors.left: parent.left
    anchors.right: parent.right
    Layout.preferredHeight: bluetoothList.height

    ListView {
      id: bluetoothList
      z: -1
      leftMargin: Theme.s(4)
      topMargin: Theme.s(4)
      bottomMargin: Theme.s(9)
      width: parent.width - 4
      height: Math.min(contentHeight, 300)
      clip: true

      model: ScriptModel{ values: BluetoothService.discovered_devices }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }

      delegate: ColumnLayout {
        id: entry
        required property var modelData
        width: ListView.view.width

        SelectableRectangle {
          text1: modelData.connected? "\uf0c1" : ""
          text2: modelData.name
          text3: BluetoothService.getBatteryLevelText(modelData)
          Layout.rightMargin: Theme.s(4)
          clickFunction: function() {
            BluetoothService.toggleDevice(entry.modelData)
          }
        }



        Text {
          font.pointSize: Theme.fontSize
          font.family: Theme.textFont
          Layout.leftMargin: Theme.s(20)
          Layout.preferredWidth: Theme.s(310)
          visible: entry.modelData.pairing
          text: "Pairing"
          color: Theme.ui.fg ?? ""
        }


      // Bluez do that but i will test in the future
      //   Connections { // This little fucker is a listener
      //   target: entry.modelData

      //   function onPairedChanged() {
      //     if (entry.modelData.paired && !entry.modelData.connected)
      //       entry.modelData.connect()
      //     }
      //  }
      }
    }
  }
}
