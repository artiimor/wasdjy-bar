pragma Singleton

import Quickshell
import Quickshell.Bluetooth

Singleton {
  property bool active: Bluetooth.defaultAdapter?.enabled ?? false
  property bool discovering: Bluetooth.defaultAdapter?.discovering ?? false
  property var paired_devices: Bluetooth.defaultAdapter?.devices.values.filter(d => d.paired) ?? []
  property var discovered_devices: Bluetooth.defaultAdapter?.devices.values.filter(d => !d.paired) ?? []

  function onOffBluetooth() {
    if (!Bluetooth.defaultAdapter) return
    Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled
  }

  function changeDiscoverState() {
    if (!Bluetooth.defaultAdapter) return
    const on = !Bluetooth.defaultAdapter.discovering
    Bluetooth.defaultAdapter.discovering = on
    Bluetooth.defaultAdapter.pairable = on
  }

  function toggleDevice(device) {
    if (device.connected) {
      device.disconnect()
    } else if (!device.paired) {
        device.trusted = true
        device.pair()
        // Not needed to connect. Bluez autoconnect if the trusted device requests it but it need to be installed
        // its auto installed in wasdjy tho
      } else {
        device.connect()
    }
  }

  function getBatteryLevelText(device) {
    if (!device.batteryAvailable) return null;

    return Math.round(device.battery * 100) + " %"
  }

  function getDeviceIcon(device) {
    const icon = device.icon ?? "";
    if (icon.includes("headset") || icon.includes("headphone")) return "\uf025";
    if (icon.includes("audio") || icon.includes("speaker")) return "\uf028";
    if (icon.includes("keyboard")) return "\uf11c";
    if (icon.includes("mouse")) return "\u{f037d}";
    if (icon.includes("phone")) return "\uf10b";
    return "\u{f00af}";
  }

  function getStatusText(device) {
    const battery = getBatteryLevelText(device);
    const state = device.connected ? I18n.tr("bluetooth.connected") : I18n.tr("bluetooth.paired");
    return battery ? state + " · " + battery : state;
  }
}
