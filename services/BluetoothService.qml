pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Bluetooth

Singleton {
  property bool active: Bluetooth.defaultAdapter?.enabled
  property ObjectModel connected_devices: Bluetooth?.defaultAdapter.devices

  function on_off_bluetooth() {
    const adapter = Bluetooth.defaultAdapter
    if (adapter) adapter.enabled = !adapter.enabled
  }
}
