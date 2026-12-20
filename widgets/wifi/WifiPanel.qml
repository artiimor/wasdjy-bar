import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import QtQuick.Controls
import qs.config
import Quickshell.Networking

MultiOptionPanel {
  visible_name: "wifi"
  enabledCheck: Wifi.wifi_enabled
  changingFunction: function() { Wifi.onOffWifi() }
  customWidth: Theme.s(380)

  SelectableRectangle {
    text1: Wifi.scannerEnabled ? "Stop scanner" : "Start scanner"
    clickFunction: function() { Wifi.change_scanning_state() }
  }

  KnownDevicesList {
    devices: Wifi.knownDevices
    subtitleFunction: function(device) { return Wifi.getIconBasedOnSignalStrength(device.signalStrength) }
    toggleFunction: function(device) { device.connected ? device.disconnect() : device.connect() }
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
    Layout.preferredHeight: networkList.height


    ListView {
      z: -1
      leftMargin: Theme.s(4)
      topMargin: Theme.s(4)
      bottomMargin: Theme.s(9)
      id: networkList
      width: parent.width - 4
      height: Math.min(contentHeight, 300)
      clip: true
      spacing: Theme.s(8)
      model: ScriptModel { values: Wifi.listAvailableNetworks() ?? [] }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }
  
      delegate: ColumnLayout {
        id: entry
        required property var modelData
        width: ListView.view.width
        spacing: Theme.s(4)
        property bool showPassword: entry.modelData.name === Wifi.selectedNetwork
  
        SelectableRectangle {
          text1: modelData.connected? "\uf0c1" : ""
          text2: modelData.name + " | " + Wifi.getIconBasedOnSignalStrength(modelData.signalStrength)
          text3: modelData.state === ConnectionState.Connecting ? "Pairing..." : Wifi.getNetworkSecurityType(modelData);
          Layout.leftMargin: Theme.s(4)
          clickFunction: function() {
            if (Wifi.requirePsk(entry.modelData)) {
              Wifi.selectedNetwork = entry.showPassword ? "" : entry.modelData.name
            } else {
              Wifi.connectToNetwork(entry.modelData, "")
            }
          }
        }
  
        RowLayout {
          Layout.fillWidth: true

          TextField {
            font.pointSize: Theme.fontSize
            id: passwordField
            property bool passwordMode: true
            property bool failed: false

            transform: Translate { id: shake }

            function fail() {
              failed = true
              clear()
              shakeAnim.restart()
            }

            onTextChanged: failed = false

            onVisibleChanged: if (visible) Qt.callLater(forceActiveFocus)

            SequentialAnimation {
              id: shakeAnim
              NumberAnimation { target: shake; property: "x"; to: -8; duration: 50 }
              NumberAnimation { target: shake; property: "x"; to: 8; duration: 80 }
              NumberAnimation { target: shake; property: "x"; to: -6; duration: 70 }
              NumberAnimation { target: shake; property: "x"; to: 6; duration: 70 }
              NumberAnimation { target: shake; property: "x"; to: 0; duration: 50 }
            }

            Layout.leftMargin: Theme.s(8)
            Layout.preferredWidth: Theme.s(310)
            visible: entry.showPassword
            placeholderText: qsTr("Enter password")
            echoMode: passwordMode? TextInput.Password : TextInput.Normal
            background: Rectangle {
              radius: Panel.globalRadius
              color: Theme.ui.launcherBg
              border.width: passwordField.failed ? 2 : 1
              border.color: passwordField.failed ? "#e5484d"
                          : passwordField.activeFocus ? Theme.ui.accent2 : Theme.ui.fg
              Behavior on border.color { ColorAnimation { duration: 150 } }
            }
            onAccepted: {
              if (text.length === 0) return
              Wifi.connectToNetwork(entry.modelData, text)
            }
          }

          Rectangle {
            visible: entry.showPassword
            color: "transparent"
            Layout.leftMargin: Theme.s(8)
            Layout.rightMargin: Theme.s(12)
            Layout.fillWidth: true
            implicitHeight: passwordField.height

            HoverHandler {
              id: mouse
              acceptedDevices: PointerDevice.mouse | PointerDevice.TouchPad
            }

            MouseArea {
              anchors.fill: parent
              cursorShape: Qt.PointingHandCursor
              onClicked: function() { 
                if (passwordField.echoMode == TextInput.Password) {
                  passwordField.echoMode = TextInput.Normal
                  return
                }
                passwordField.echoMode = TextInput.Password
              }
            }

            Text {
              font.pointSize: Theme.fontSize
              text: passwordField.echoMode == TextInput.Password? "\uf06e" : "\uf070"
              color: Theme.ui.fg ?? ""
            }
          }

          Connections { // This little fucker is a listener
            target: entry.modelData

            function onConnectedChanged() {
              if (entry.modelData.connected) {
                Wifi.pendingNetwork = ""
                Wifi.selectedNetwork = ""
                passwordField.clear()
              }
            }

            function onConnectionFailed(reason) {
              passwordField.fail()
              if (reason === ConnectionFailReason.NoSecrets) {
                entry.modelData.forget()
              }
            }
          }
        }
      }
    }
  }
}

