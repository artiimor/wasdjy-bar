import QtQuick
import qs.components
import qs.services

PopUpPanel {
  visible_name: "bright"
  implicitHeight: 60
  property var backupSection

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
      if (Panel.activeSection != "bright") {
        backupSection = Panel.activeSection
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
      if (backupSection && Panel.activeSection == "bright")
        Panel.activeSection = backupSection
      backupSection = undefined
      Panel.passive = false
    }
  }
}
