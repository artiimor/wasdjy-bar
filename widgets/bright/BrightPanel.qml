import QtQuick
import qs.components
import qs.services
import qs.config
import QtQuick.Layouts

PopUpPanel {
  visible_name: "bright"
  implicitHeight: Theme.s(100) + header.implicitHeight + Theme.spaceMd

  property bool first: true

  PanelHeader {
    id: header
    anchors.top: parent.top
    anchors.topMargin: Theme.spaceXl
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    title: "Brillo"
  }

  // Slider of bright
  IconSlider {
    id: slider
    anchors.top: header.bottom
    anchors.topMargin: Theme.spaceMd
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    icon: Bright.getIcon()
    value: Bright.getActualBright()
    onMoved: (value) => Bright.setBrightByPercentaje(value)
  }

  // TODO have in the same item bottom and slider...
  // night mode
  Item {
    id: nightMode
    anchors.top: slider.bottom
    anchors.topMargin: Theme.spaceXl
    anchors.left: parent.left
    anchors.leftMargin: Theme.spaceLg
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
      anchors.fill: parent
      onClicked: function() {
        NightMode.toggleNightMode()
        console.log(NightMode.nightModeActive)
      }
      HoverHandler {
        cursorShape: Qt.PointingHandCursor
      }
    }
  }

  // Slider of night temp
  IconSlider {
    id: nightSlider
    from: NightMode.minTemperature
    to: NightMode.maxTemperature
    value: NightMode.nightTemperature
    inPercentaje: false
    anchors.top: slider.bottom
    anchors.topMargin: Theme.spaceXl
    anchors.left: nightMode.right
    anchors.right: parent.right
    icon: ""
    onMoved: (value) => NightMode.changeTemperature(value)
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
