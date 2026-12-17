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
  customWidth: 380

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
        property bool showPassword: entry.modelData.name === Wifi.pendingNetwork
  
        SelectableRectangle {
          text1: modelData.connected? "\uf0c1" : ""
          text2: modelData.name + " | " + Wifi.getIconBasedOnSignalStrength(modelData.signalStrength)
          text3: Wifi.getNetworkSecurityType(modelData);
          Layout.leftMargin: 4
          clickFunction: function() {
            if (Wifi.requirePsk(entry.modelData)) {
              entry.showPassword = !entry.showPassword
              if (entry.showPassword) {
                passwordField.forceActiveFocus()
              }
            } else {
              // TODO NO. Queremos darle al boton de conectar imagino
              Wifi.connectToNetwork(entry.modelData, "")
            }
          }
        }
  
        RowLayout {
          Layout.fillWidth: true

          TextField {
            id: passwordField
            property bool passwordMode: true
            property bool failed: false

            transform: Translate { id: shake }

            function fail() {
              failed = true
              shakeAnim.restart()
            }

            onTextChanged: failed = false

            SequentialAnimation {
              id: shakeAnim
              NumberAnimation { target: shake; property: "x"; to: -8; duration: 50 }
              NumberAnimation { target: shake; property: "x"; to: 8; duration: 80 }
              NumberAnimation { target: shake; property: "x"; to: -6; duration: 70 }
              NumberAnimation { target: shake; property: "x"; to: 6; duration: 70 }
              NumberAnimation { target: shake; property: "x"; to: 0; duration: 50 }
            }

            Layout.leftMargin: 8
            Layout.preferredWidth: 310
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
              Wifi.connectToNetwork(entry.modelData, text)
            }
          }

          Rectangle {
            visible: entry.showPassword
            color: "transparent"
            
            Layout.leftMargin: 8
            Layout.rightMargin: 12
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
              text: passwordField.echoMode == TextInput.Password? "\uf06e" : "\uf070"
              color: Theme.ui.fg ?? ""
            }
          }

          Connections { // This little fucker is a listener
            target: entry.modelData
            // commented for development

            function onConnectedChanged() {
              if (entry.modelData.connected) Wifi.pendingNetwork = ""
            }

            function onConnectionFailed(reason) {
              // keep pendingNetwork so the password field stays visible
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

