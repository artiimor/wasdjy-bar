import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.components

Section {
  id: root
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    BarSection {
      section_color: Theme.ui.fg ?? ""
      icon: getIcon(BluetoothService.active)
    }
  }

  MouseArea {
    onClicked: Panel.activatePanel("bluetooth")
    anchors.fill: parent
  }

  function getIcon(bluetooth_state) {
    if (bluetooth_state) return "\u{f00af}";
    return "\u{f00b2}";
  }
}
