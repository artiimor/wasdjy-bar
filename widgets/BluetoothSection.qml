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
    onClicked: bluetooth_panel.visible = !bluetooth_panel.visible
    anchors.fill: parent
  }

  BluetoothPanel {
    id: bluetooth_panel
    anchor.item: root
  }
}
