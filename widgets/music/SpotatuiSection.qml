import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import Quickshell.Networking
import qs.components
import qs.services.notifications

Section {
  id: root
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    BarSection {
      section_color: Theme.ui.fg ?? ""
      icon: "\uf1bc"
    }
  }

  MouseArea {
    onClicked: function() {
      Panel.activatePanel(spotatui.visible_name)
    }
    anchors.fill: parent
  }

  Spotatui {
    id: spotatui
    visible_name: "spotatui"
  }
}
