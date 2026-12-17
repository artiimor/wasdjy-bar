import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import QtQuick.Controls
import qs.config

MultiOptionPanel {
  visible_name: "wifi"
  enabledCheck: Wifi.wifi_enabled
  changingFunction: function() { Wifi.onOffWifi() }
  customWidth: 380

  SelectableRectangle {
    text1: Wifi.scannerEnabled ? "Stop scanner" : "Start scanner"
    clickFunction: function() { Wifi.change_scanning_state() }
  }

  Repeater {
    model: ScriptModel { values: Wifi.knownDevices }

    SelectableRectangle {
      required property var modelData
      text1: modelData.connected ? "\uf0c1" : ""
      text2: modelData.name
      text3: BluetoothService.getBatteryLevelText(modelData)
      clickFunction: function() { Wifi.connectToNetwork(modelData, "") }
    }
  }

  Rectangle {
    z: 1
    anchors.leftMargin: -3
    anchors.rightMargin: -3
    Layout.fillWidth: true
    color: "transparent"
    border.color: Theme.ui.border
    border.width: 1
    anchors.left: parent.left
    anchors.right: parent.right
    Layout.preferredHeight: networkList.height


    ListView {
      z: -1
      leftMargin: 4
      topMargin: 4
      bottomMargin: 9
      id: networkList
      width: parent.width - 4
      height: Math.min(contentHeight, 300)
      clip: true
      spacing: 8
      model: ScriptModel { values: Wifi.listAvailableNetworks() ?? [] }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }
  
      delegate: ColumnLayout {
        id: entry
        required property var modelData
        width: ListView.view.width
        spacing: 4
        property bool showPassword: false
  
        SelectableRectangle {
          text1: modelData.connected? "\uf0c1" : ""
          text2: modelData.name + " | " + Wifi.getIconBasedOnSignalStrength(modelData.signalStrength)
          text3: Wifi.getNetworkSecurityType(modelData);
          clickFunction: function() {
            if (Wifi.requirePsk(entry.modelData)) {
              entry.showPassword = !entry.showPassword
              if (entry.showPassword) {
                passwordField.forceActiveFocus()
              }
            } else {
              Wifi.connectToNetwork(entry.modelData, "")
            }
          }
        }
  
        TextField {
          id: passwordField
          Layout.fillWidth: true
          visible: entry.showPassword
          placeholderText: qsTr("Enter password")
          echoMode: TextInput.Password
          onAccepted: {
            Wifi.connectToNetwork(entry.modelData, text)
            entry.showPassword = false
          }
        }
      }
    }
  }
}

