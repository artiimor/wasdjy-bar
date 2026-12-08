import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.butter
    icon: getIcon()
  }

  function getIcon() {
    return "\u{f05a9}"
  }

  MouseArea {
    onClicked: activatePanel(wifi.visible_name)
    anchors.fill: parent
  }

  WifiPanel {
    id: wifi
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
