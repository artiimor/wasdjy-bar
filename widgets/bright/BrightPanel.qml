import QtQuick
import qs.components
import qs.services
import qs.config
import QtQuick.Layouts

PopUpPanel {
  visible_name: "bright"
  implicitHeight: Theme.s(60)

  property bool first: true

  // Slider of bright
  IconSlider {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    icon: Bright.getIcon()
    value: Bright.getActualBright()
    onMoved: (value) => Bright.setBrightByPercentaje(value)
  }

  // night mode
  Item {
    id: nightMode
    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    RowLayout {
      id: row
      BarSection {
        section_color: Theme.ui.fg ?? ""
        icon: NightMode.getIcon()
      }
    }

    MouseArea {
      onClicked: function() {
        NightMode.toggleNightMode()
        console.log(NightMode.nightModeActive)
      }
      anchors.fill: parent
    }
  }

  Connections { // This little fucker is a listener
    target: Bright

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
