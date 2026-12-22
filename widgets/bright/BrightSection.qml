import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import qs.config

Section {
  id: root
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    BarSection {
      section_color: Theme.ui.fg ?? ""
      icon: Bright.getIcon()
      // text: Math.round(Bright.getActualBright() * 100) + "%"
    }
  }

  MouseArea {
    onClicked: Panel.activatePanel(bright_panel.visible_name)
    anchors.fill: parent
  }

  BrightPanel {
    id: bright_panel
  }
}
