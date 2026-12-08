import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import qs.widgets

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.fg
    icon: Audio.getIcon()
    text: Math.round(Audio.volume * 100) + " %"
  }
  
  MouseArea {
    onClicked: activatePanel(audio_panel.visible_name)
    anchors.fill: parent
  }

  AudioPanel {
    id: audio_panel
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
