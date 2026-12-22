import QtQuick
import qs.components
import qs.services
import qs.config

PopUpPanel {
  visible_name: "audio"
  property bool first: true

  implicitHeight: calculateHeight()
  onVisibleChanged: if (!visible) Audio.showAllDevices = false


  Text {
    id: mainTitle
    anchors.top: parent.top
    anchors.topMargin: Theme.spaceXl
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.leftMargin: Theme.spaceLg
    anchors.rightMargin: Theme.spaceLg
    elide: Text.ElideRight
    font.pointSize: Theme.fontSize * 0.8
    font.family: Theme.textFont
    text: "Principal" + (Audio.defaultName ? " · " + Audio.defaultName : "")
    color: Theme.ui.accent2 ?? ""
  }

  IconSlider {
    id: mainSlider
    anchors.top: mainTitle.bottom
    anchors.topMargin: Theme.spaceXs
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    icon: Audio.getIcon()
    value: Audio.volume
    onMoved: (value) => Audio.setVolume(value)
  }

  Column {
    id: devicesColumn
    visible: Audio.showAllDevices
    anchors.top: mainSlider.bottom
    anchors.topMargin: Theme.s(50)
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    spacing: Theme.spaceLg

    Repeater {
      model: Audio.sinkNodes

      delegate: Column {
        required property var modelData
        width: parent.width
        spacing: Theme.spaceXs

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
    height = Theme.s(20) + Theme.s(18) + Theme.s(24)
    if (!devicesColumn.visible) {
      return height
    }

    return height + (Audio.sinkNodes.length > 0 ? Theme.s(10) + Audio.sinkNodes.length * Theme.s(50) : 0)
  }
}
