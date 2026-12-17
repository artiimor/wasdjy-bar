pragma Singleton

import Quickshell
import Quickshell.Bluetooth

Singleton {
  property bool active: Bluetooth.defaultAdapter?.enabled ?? false
  property bool discovering: Bluetooth.defaultAdapter?.discovering ?? false
  property var paired_devices: Bluetooth.defaultAdapter?.devices.values.filter(d => d.paired) ?? []
  property var discovered_devices: Bluetooth.defaultAdapter?.devices.values.filter(d => !d.paired) ?? []

  function onOffBluetooth() {
    Bluetooth.defaultAdapter.enabled = !Bluetooth.defaultAdapter.enabled
  }

  function changeDiscoverState() {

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
      } else {
        device.connect()
    }
  }

  function getBatteryLevelText(device) {
    if (!device.batteryAvailable) return null;

    return Math.round(device.battery * 100) + " %"
  }
}
