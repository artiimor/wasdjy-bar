import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import QtQuick.Controls
import qs.config
import Quickshell.Networking

MultiOptionPanel {
  id: root

  readonly property string emptyKey: {
    if (!Wifi.wifi_device) return "wifi.noAdapter"
    if (!Wifi.wifi_enabled) return "wifi.off"
    return Wifi.wifi_device.networks.values.length === 0 ? "wifi.noNetworks" : ""
  }

  visible_name: "wifi"
  enabledCheck: Wifi.wifi_enabled
  changingFunction: function() { Wifi.onOffWifi() }
  customWidth: Theme.s(380)

  title: "Wi-Fi"
  actionIcon: "\uf002"
  actionActive: Wifi.scannerEnabled ?? false
  actionFunction: function() { Wifi.change_scanning_state() }

  Text {
    visible: root.emptyKey !== ""
    text: visible ? I18n.tr(root.emptyKey) : ""
    font.pointSize: Theme.fontSize
    font.family: Theme.textFont
    color: Theme.ui.muted ?? ""
    Layout.alignment: Qt.AlignHCenter
  }

  KnownDevicesList {
    devices: root.emptyKey ? [] : Wifi.knownDevices
    iconFunction: function(device) { return Wifi.getIconBasedOnSignalStrength(device.signalStrength) }
    subtitleFunction: function(device) { return device.connected ? I18n.tr("wifi.connected") : I18n.tr("wifi.saved") }
    toggleFunction: function(device) { device.connected ? device.disconnect() : device.connect() }
  }

  ColumnLayout {
    visible: root.emptyKey === ""
    Layout.fillWidth: true
    spacing: Theme.spaceSm

    Text {
      text: I18n.tr("wifi.otherNetworks")
      font.pointSize: Theme.fontSize * 0.85
      font.family: Theme.textFont
      color: Theme.ui.muted ?? ""
      Layout.leftMargin: Theme.spaceLg
    }

    ListView {
      id: networkList
      Layout.fillWidth: true
      Layout.preferredHeight: Math.min(contentHeight, 300)
      clip: true
      model: ScriptModel { values: root.emptyKey ? [] : Wifi.listAvailableNetworks() }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }

      delegate: ColumnLayout {
        id: entry
        required property var modelData
        width: ListView.view.width
        property bool showPassword: entry.modelData.name === Wifi.selectedNetwork
        readonly property bool isSecured: entry.modelData.security !== WifiSecurityType.Open
                                       && entry.modelData.security !== WifiSecurityType.Unknown

        ListRow {
          icon: Wifi.getIconBasedOnSignalStrength(entry.modelData.signalStrength)
          label: entry.modelData.name
          subtitle: entry.modelData.state === ConnectionState.Connecting ? I18n.tr("wifi.connecting") : ""
          trailingIcon: entry.isSecured ? "\uf023" : ""
          textColor: entry.modelData.connected ? Theme.ui.accent ?? "" : Theme.ui.fg ?? ""
          labelOpacity: entry.modelData.state === ConnectionState.Connecting ? 0.6 : 1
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
            font.family: Theme.textFont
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

            Layout.leftMargin: Theme.spaceMd
            Layout.preferredWidth: Theme.s(310)
            visible: entry.showPassword
            placeholderText: I18n.tr("wifi.password")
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
            Layout.leftMargin: Theme.spaceMd
            Layout.rightMargin: Theme.spaceLg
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

