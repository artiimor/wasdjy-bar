import Quickshell
import QtQuick
import QtQuick.Controls
import qs.config
import qs.services
import qs.widgets

PopUpPanel {
  visible_name: "audio"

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

