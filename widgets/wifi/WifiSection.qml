import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import Quickshell.Networking
import qs.components

Section {
  id: root
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    BarSection {
      section_color: Theme.ui.mint ?? ""
      // text: Wifi.wifi_connected_network.name
      icon: getIcon()
    }
  }

  function getIcon() {

    if (Wifi.wifi_device === undefined) {
      return "\u{f092b}"
    }
    switch (Wifi.wifi_device.state) {
      case ConnectionState.Disconnected:
        return "\u{f092b}";
      case ConnectionState.Connecting:
        return "\u{f05a9}";
      case ConnectionState.Connected:
        // TODO refactor lol
        let signalStrength = Wifi.wifi_connected_network?.signalStrength;
        return Wifi.getIconBasedOnSignalStrength(signalStrength)
    }

    return "\u{f05a9}"
  }

  MouseArea {
    onClicked: Audio.debug() // Panel.activatePanel(wifi.visible_name)
    anchors.fill: parent
  }

  WifiPanel {
    id: wifi
  }
}
