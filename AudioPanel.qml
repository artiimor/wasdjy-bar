import Quickshell
import QtQuick
import QtQuick.Controls

PopupWindow {
   anchor.item: parent
   anchor.margins.top: 10
   anchor.rect.x: parentWindow.width
   anchor.rect.y: parentWindow.height
   width: 500
   height: 50
   visible: false

  Rectangle {
    width: parent.width - 20
    height: parent.height - 25
    color: "red"
    border.color: "black"
    border.width: 3
    radius: 10
    anchors.centerIn: parent

    Slider {
      anchors.fill: parent
      from: 0
      to: 1
      value: Audio.volume
      onMoved: Audio.setVolume(value)
    }
  }
}

