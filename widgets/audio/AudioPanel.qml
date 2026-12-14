import QtQuick
import qs.components
import qs.services

PopUpPanel {
  visible_name: "audio"
  implicitHeight: 60

  IconSlider {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    icon: Audio.getIcon()
    value: Audio.volume
    onMoved: (value) => Audio.setVolume(value)
  }
}
