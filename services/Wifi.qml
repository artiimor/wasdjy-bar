pragma Singleton

import Quickshell
import Quickshell.Networking

Singleton {
  // TODO maybe in the future check every posibility of devices. Now i use the first only
  property bool wifi_enabled: Networking.wifiEnabled
  // Wifi adaptator
  property var wifi_device: Networking.devices.values.filter(n => n.type === DeviceType.Wifi)[0]
  // The wifi i'm connected
  property var wifi_connected_network: wifi_device?.networks.values.find(n => n.connected)
  // scanning devices or not. Can change with below function
  property var scannerEnabled: wifi_device?.scannerEnabled
  property var knownDevices: wifi_device?.networks?.values?.filter(n => n.known && n.name != pendingNetwork)

  function onOffWifi() {
    Networking.wifiEnabled = !Networking.wifiEnabled
  }

  function scan_networks() {
    Networking.checkConnectivity();
  }

  // Network we are currently trying to connect to (keeps its row alive)
  property string pendingNetwork: ""
  // Network whose password field is open
  property string selectedNetwork: ""

  function listAvailableNetworks() {
    return wifi_device.networks.values.filter(n => !n.known || n.name === pendingNetwork)
  }

  function change_scanning_state() {
    if (!wifi_device) return;
    Wifi.wifi_device.scannerEnabled = !Wifi.wifi_device.scannerEnabled;
  }

  function requirePsk(network) {
    if (network.known || network.connected) {
      return false;
    }

    switch(network.security) {
      case (WifiSecurityType.WpaPsk):
        return true;
      case (WifiSecurityType.Wpa2Psk):
        return true;
      case (WifiSecurityType.Sae):
        return true;
    }
    return false;
  }

  function connectToNetwork(network, psk) {
    if (network.connected) {
      network.disconnect();
      return;
    }

    pendingNetwork = network.name

    if (requirePsk(network)) {
      network.connectWithPsk(psk);
      return;
    }

    network.connect();
  }

  function getNetworkSecurityType(network) {
    return WifiSecurityType.toString(network.security);
  }

  function compareNetworkSignalStrength(networkA, networkB) {
    return networkB.signalStrength - networkA.signalStrength;
  }

  function getIconBasedOnSignalStrength(signalStrength) {
    if (signalStrength === 0 || signalStrength === undefined) {
      return "\u{f092f}";
    } else if (signalStrength <= 0.25) {
      return "\u{f091f}";
    } else if (signalStrength > 0.25 && 
               signalStrength <= 0.5) {
      return "\u{f0922}";
    } else if (signalStrength > 0.5 &&
               signalStrength <= 0.75) {
      return "\u{f0925}";
    } else {
      return "\u{f0928}";
    }
 
    return "\u{f05a9}"
  }

}
