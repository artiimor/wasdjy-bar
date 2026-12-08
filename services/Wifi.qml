pragma Singleton

import Quickshell
import Quickshell.Networking

Singleton {
  // TODO maybe in the future check every posibility of devices. Now i use the first only

  // Wifi adaptator
  property var wifi_device: Networking.devices.values.filter(n => n.type === DeviceType.Wifi)[0]
  // The wifi i'm connected
  property var wifi_connected_network: wifi_device?.networks.values.find(n => n.connected);

  function scan_networks() {
    Networking.checkConnectivity();
  }
}
