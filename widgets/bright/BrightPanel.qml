import QtQuick
import qs.components
import qs.services
import qs.config
import QtQuick.Layouts

PopUpPanel {
  visible_name: "bright"
  implicitHeight: Theme.s(100) + header.implicitHeight + Theme.spaceMd
    + (toggle.visible ? toggle.height + Theme.spaceLg : 0)
    + (monitorsColumn.visible ? monitorsColumn.implicitHeight + Theme.spaceLg : 0)

  property bool first: true
  onVisibleChanged: {
    if (visible) {
      Bright.monitors.forEach(monitor => monitor.read())
    }
    else {
      Bright.showAllDisplays = false
    }
  }

  PanelHeader {
    id: header
    anchors.top: parent.top
    anchors.topMargin: Theme.spaceXl
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    title: I18n.tr("bright.title")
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

  Text {
    id: toggle

    // On a desktop PC the first monitor is already in the main slider
    visible: !Panel.passive && Bright.monitors.length > (Bright.device ? 0 : 1)
    anchors.top: slider.bottom
    anchors.topMargin: Theme.spaceLg
    anchors.left: parent.left
    anchors.leftMargin: Theme.spaceLg
    text: Bright.showAllDisplays ? "\uf077  " + I18n.tr("bright.allScreens") : "\uf078"
    font.pointSize: Theme.fontSize * 0.8
    font.family: Theme.textFont
    color: Bright.showAllDisplays ? Theme.ui.accent ?? "" : Theme.ui.muted ?? ""

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: Bright.showAllDisplays = !Bright.showAllDisplays
    }
  }

  Column {
    id: monitorsColumn
    visible: toggle.visible && Bright.showAllDisplays
    anchors.top: toggle.bottom
    anchors.topMargin: Theme.spaceLg
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    spacing: Theme.spaceLg

    Repeater {
      model: Bright.monitors

      delegate: Column {
        required property var modelData
        width: parent.width
        spacing: Theme.spaceSm

        Text {
          text: modelData.name
          font.pointSize: Theme.fontSize * 0.8
          font.family: Theme.textFont
          color: Theme.ui.accent2 ?? ""
        }

        IconSlider {
          width: parent.width
          icon: Bright.getIcon(modelData.value)
          value: modelData.value
          onMoved: (value) => modelData.set(value)
        }
      }
    }
  }

  // TODO have in the same item bottom and slider...
  // night mode
  Item {
    id: nightMode
    anchors.top: monitorsColumn.visible ? monitorsColumn.bottom : toggle.visible ? toggle.bottom : slider.bottom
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
    anchors.top: monitorsColumn.visible ? monitorsColumn.bottom : toggle.visible ? toggle.bottom : slider.bottom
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
