import QtQuick
import qs.components
import qs.services
import qs.config

PopUpPanel {
  visible_name: "bright"
  implicitHeight: Theme.s(60)

  property bool first: true

  IconSlider {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    icon: Bright.getIcon()
    value: Bright.getActualBright()
    onMoved: (value) => Bright.setBrightByPercentaje(value)
  }

  Connections { // This little fucker is a listener
    target: Bright
    // commented for development

    function onActualBrightChanged() {
      if (first) { first = false; return }
      if (Panel.activeSection != "bright") {
        Panel.lastActiveSection = Panel.activeSection
        Panel.passive = true
        Panel.activatePanel("bright")
      }

      timer.restart()
    }
  }

  Timer {
    id: timer
    interval: 1500; running: false; repeat: false
    onTriggered: {
      if (Panel.lastActiveSection && Panel.activeSection == "bright")
        Panel.activeSection = Panel.lastActiveSection
      Panel.lastActiveSection = undefined
      Panel.passive = false
    }
  }
}
