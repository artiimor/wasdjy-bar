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
    onClicked: Panel.activatePanel(bluetooth_panel.visible_name)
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
}
