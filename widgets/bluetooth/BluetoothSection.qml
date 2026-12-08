import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.cyan
    icon: getIcon(BluetoothService.active)
  }

  MouseArea {
    onClicked: activatePanel(bluetooth_panel.visible_name)
    anchors.fill: parent
  }

  BluetoothPanel {
    id: bluetooth_panel
    anchor.item: root
  }

  function getIcon(bluetooth_state) {
    if (bluetooth_state) return "\u{f00af}";
    return "\u{f00b2}";
  }

  function activatePanel(visible_name) {
    // debug shit
    Wifi.scan_networks();
    console.log(Wifi.wifi_network.networks.values.find(n => n.connected)?.signalStrength);


    // end of debug shit
    if (Panel.active_section == visible_name) {
      Panel.active_section = "";
    } else {
      Panel.active_section = visible_name
    }
  }

}
