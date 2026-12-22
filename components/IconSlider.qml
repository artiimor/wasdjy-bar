import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.config
import qs.services

RowLayout {
  id: root
  property string icon
  property real value
  signal moved(real value)
  property real from: 0
  property real to: 1
  property bool inPercentaje: true

  spacing: Theme.spaceMd

  Text {
    font.pointSize: Theme.fontSize
    text: root.icon
    font.family: Theme.iconFont
    color: Theme.ui.accent ?? ""
  }

  Slider {
    id: slider
    Layout.fillWidth: true
    implicitHeight: Theme.s(14)
    from: root.from
    to: root.to
    value: root.value
    onMoved: root.moved(value)

    background: Rectangle {
      x: slider.leftPadding
      y: slider.topPadding + (slider.availableHeight - height) / 2
      width: slider.availableWidth
      height: Theme.s(14)
      radius: Panel.globalRadius
      color: Theme.ui.bg ?? ""

      Rectangle {
        width: slider.visualPosition * (parent.width - slider.handle.width) + slider.handle.width
        height: parent.height
        radius: Panel.globalRadius
        gradient: Gradient {
          orientation: Gradient.Horizontal
          GradientStop { position: 0; color: Qt.alpha(Theme.ui.accent ?? "transparent", 0.1) }
          GradientStop { position: 1; color: Theme.ui.accent ?? "transparent" }
        }
      }
    }

    handle: Rectangle {
      x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
      y: slider.topPadding + (slider.availableHeight - height) / 2
      width: Theme.s(14)
      height: Theme.s(14)
      radius: Panel.globalRadius
      color: Theme.ui.accent ?? ""
    }
  }

  Text {
    font.pointSize: Theme.fontSize
    font.family: Theme.textFont
    text: inPercentaje? Math.round(root.value * 100) + " %" : root.value
    color: Theme.ui.accent2 ?? ""
  }
}
