import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

RowLayout {
  id: root
  BarSection {
    section_color: Theme.ui.fg
    icon: getIcon()
    text: Math.round(Audio.volume * 100) + " %"
  }

  function getIcon() {
    if (Audio.volume == 0) return "\u{f0581}"
    if (Audio.volume <= 0.33) return "\u{f057f}"
    if (Audio.volume > 0.33 && Audio.volume <= 0.66) return "\u{f0580}"
    return "\u{f057e}"
  }

  MouseArea {
    onClicked: audio_panel.visible = !audio_panel.visible
    anchors.fill: parent
  }

  AudioPanel {
    id: audio_panel
    anchor.item: root
  }
}
