import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.fg
    icon: Bright.getIcon()
    text: Math.round(Bright.getActualBright()) + "%"
  }
  
  // MouseArea {
  //   onClicked: activatePanel(audio_panel.visible_name)
  //   anchors.fill: parent
  // }

  // AudioPanel {
  //   id: audio_panel
  //   anchor.item: root
  // }
}
