import Quickshell
import QtQuick
import QtQuick.Controls
import qs.config
import qs.services

PopupWindow {
   anchor.item: parent
   color: "transparent"
   anchor.margins.top: 10
   anchor.rect.x: parentWindow.implicitWidth
   anchor.rect.y: parentWindow.implicitHeight
   implicitWidth: 300
   implicitHeight: 120
   visible: false

  Rectangle {
    anchors.fill: parent
    color: Theme.ui.bg
    border.color: Theme.ui.fg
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
        color: Theme.ui.bg

        Rectangle {
          width: slider.visualPosition * parent.width
          height: parent.height
          radius: 5
          color: Theme.ui.fg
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

