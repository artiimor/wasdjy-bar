import Quickshell
import QtQuick
import QtQuick.Controls

PopupWindow {
   anchor.item: parent
   color: "transparent"
   anchor.margins.top: 10
   anchor.rect.x: parentWindow.width
   anchor.rect.y: parentWindow.height
   width: 300
   height: 120
   visible: false

  Rectangle {
    anchors.fill: parent
    color: "#1e1e2e"
    border.color: "white"
    border.width: 1
    radius: 5

    Slider {
      id: slider
      anchors.fill: parent
      anchors.margins: 10
      from: 0
      to: 1
      value: Audio.volume
      onMoved: Audio.setVolume(value)

      background: Rectangle {
        x: slider.leftPadding
        y: slider.topPadding + (slider.availableHeight - height) / 2
        width: slider.availableWidth
        height: 14
        radius: 5
        color: "#313244"

        Rectangle {
          width: slider.visualPosition * parent.width
          height: parent.height
          radius: 5
          color: "white"
        }
      }

      handle: Rectangle {
        x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
        y: slider.topPadding + (slider.availableHeight - height) / 2
        width: 14
        height: 14
        radius: 5
        color: "white"
      }
    }
  }
}

