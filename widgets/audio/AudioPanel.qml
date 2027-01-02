import QtQuick
import qs.components
import qs.services
import qs.config

PopUpPanel {
  visible_name: "audio"
  property bool first: true

  implicitHeight: calculateHeight()
  onVisibleChanged: if (!visible) Audio.showAllDevices = false


  PanelHeader {
    id: header
    anchors.top: parent.top
    anchors.topMargin: Theme.spaceXl
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    title: I18n.tr("audio.title")
  }

  IconSlider {
    id: mainSlider
    anchors.top: header.bottom
    anchors.topMargin: Theme.spaceMd
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    icon: Audio.getIcon()
    value: Audio.volume
    onMoved: (value) => Audio.setVolume(value)
  }

  Item {
    id: devicesToggle
    visible: !Panel.passive
    anchors.top: mainSlider.bottom
    anchors.topMargin: Theme.spaceLg
    anchors.left: parent.left
    anchors.leftMargin: Theme.spaceLg
    implicitWidth: toggleRow.implicitWidth
    implicitHeight: toggleRow.implicitHeight
    width: implicitWidth
    height: implicitHeight

    Row {
      id: toggleRow
      spacing: Theme.spaceMd

      Text {
        text: Audio.showAllDevices ? "\uf077" : "\uf078"
        font.pointSize: Theme.fontSize * 0.8
        font.family: Theme.iconFont
        color: Audio.showAllDevices ? Theme.ui.accent ?? "" : Theme.ui.muted ?? ""
        anchors.verticalCenter: parent.verticalCenter
      }

      Text {
        visible: Audio.showAllDevices
        text: I18n.tr("audio.allDevices")
        font.pointSize: Theme.fontSize * 0.8
        font.family: Theme.textFont
        color: Audio.showAllDevices ? Theme.ui.accent ?? "" : Theme.ui.muted ?? ""
      }
    }

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: Audio.showAllDevices = !Audio.showAllDevices
    }
  }

  Column {
    id: devicesColumn
    visible: Audio.showAllDevices
    anchors.top: devicesToggle.bottom
    anchors.topMargin: Theme.spaceLg
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    spacing: Theme.spaceLg

    Repeater {
      model: Audio.sinkNodes

      delegate: Column {
        required property var modelData
        width: parent.width
        spacing: Theme.spaceSm

        Text {
          width: parent.width
          elide: Text.ElideRight
          font.pointSize: Theme.fontSize * 0.8
          font.family: Theme.textFont
          text: modelData.description || modelData.nickname || modelData.name
          color: Theme.ui.accent2 ?? ""
          MouseArea {
            anchors.fill: parent
            onClicked: function() {
              Audio.setNodeAsDefaultAudioSink(modelData)
            }
            HoverHandler {
              cursorShape: Qt.PointingHandCursor
            }
          }
        }

        IconSlider {
          width: parent.width
          icon: "\u{f057e}"
          value: modelData.audio?.volume ?? 0
          onMoved: (value) => Audio.setVolumeInNode(modelData, value)
        }
      }
    }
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

  function calculateHeight() {
    let h = Theme.spaceXl + header.implicitHeight
          + Theme.spaceMd + mainSlider.implicitHeight
          
    if (devicesToggle.visible) h += Theme.spaceLg + devicesToggle.implicitHeight
    if (devicesColumn.visible) {
      h += Theme.spaceLg + devicesColumn.implicitHeight
    }
    return h + Theme.spaceXl
  }
}
