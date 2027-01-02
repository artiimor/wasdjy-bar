import Quickshell
import Quickshell.Bluetooth
import QtQuick
import QtQuick.Layouts
import qs.services
import QtQuick.Controls
import qs.components
import qs.config

MultiOptionPanel {
  id: root

  readonly property string emptyKey: {
    if (!Bluetooth.defaultAdapter) return "bluetooth.noAdapter"
    if (!BluetoothService.active) return "bluetooth.off"
    return Bluetooth.defaultAdapter.devices.values.length === 0 ? "bluetooth.noDevices" : ""
  }

  visible_name: "bluetooth"
  enabledCheck: BluetoothService.active
  changingFunction: function() { BluetoothService.onOffBluetooth() }
  customWidth: Theme.s(380)
  title: "Bluetooth"
  actionIcon: "\uf002"
  actionActive: BluetoothService.discovering
  actionFunction: function() { BluetoothService.changeDiscoverState() }

  Text {
    visible: root.emptyKey !== ""
    text: visible ? I18n.tr(root.emptyKey) : ""
    font.pointSize: Theme.fontSize
    font.family: Theme.textFont
    color: Theme.ui.muted ?? ""
    Layout.alignment: Qt.AlignHCenter
  }

  KnownDevicesList {
    devices: root.emptyKey ? [] : BluetoothService.paired_devices
    iconFunction: function(device) { return BluetoothService.getDeviceIcon(device) }
    subtitleFunction: function(device) { return BluetoothService.getStatusText(device) }
    toggleFunction: function(device) { BluetoothService.toggleDevice(device) }
  }

  ColumnLayout {
    visible: root.emptyKey === ""
    Layout.fillWidth: true
    spacing: Theme.spaceSm

    Text {
      text: I18n.tr("bluetooth.otherDevices")
      font.pointSize: Theme.fontSize * 0.85
      font.family: Theme.textFont
      color: Theme.ui.muted ?? ""
      Layout.leftMargin: Theme.spaceLg
    }

    ListView {
      id: bluetoothList
      Layout.fillWidth: true
      Layout.preferredHeight: Math.min(contentHeight, 300)
      clip: true

      model: ScriptModel{ values: root.emptyKey ? [] : BluetoothService.discovered_devices }
      ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
      }

      delegate: ListRow {
        id: entry
        required property var modelData
        width: ListView.view.width
        icon: BluetoothService.getDeviceIcon(entry.modelData)
        label: entry.modelData.name
        subtitle: entry.modelData.pairing ? I18n.tr("bluetooth.pairing") : ""
        clickFunction: function() { BluetoothService.toggleDevice(entry.modelData) }
      }
    }
  }
}
