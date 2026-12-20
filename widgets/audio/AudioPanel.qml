import QtQuick
import qs.components
import qs.services
import qs.config

PopUpPanel {
  visible_name: "audio"
  implicitHeight: Theme.s(60)

  property bool first: true

  IconSlider {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    icon: Audio.getIcon()
    value: Audio.volume
    onMoved: (value) => Audio.setVolume(value)
  }

  Connections { // This little fucker is a listener
    target: Audio

    function onVolumeChanged() {
      if (first) { first = false; return }
      if (Panel.activeSection != "audio") {
        Panel.lastActiveSection = Panel.activeSection
        Panel.passive = true
        Panel.activatePanel("audio")
      }

      timer.restart()
    }
  }

  Timer {
    id: timer
    interval: 1500; running: false; repeat: false
    onTriggered: {
      if (Panel.lastActiveSection && Panel.activeSection == "audio")
        Panel.activeSection = Panel.lastActiveSection
      Panel.lastActiveSection = undefined
      Panel.passive = false
    }
  }
}
