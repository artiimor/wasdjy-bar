import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.cyan
    icon: "\u{f00af}"
  }

  MouseArea {
    onClicked: activatePanel(bluetooth_panel.visible_name)
    anchors.fill: parent
  }

  BluetoothPanel {
    id: bluetooth_panel
    anchor.item: root
  }

  function activatePanel(visible_name) {
    if (Panel.active_section == visible_name) {
      Panel.active_section = "";
    } else {
      Panel.active_section = visible_name
    }
  }

}
