import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import qs.config

RowLayout {
  id: root
  property string icon: ""
  property string text: ""
  property string section_color: ""
  property string imagePath: ""

  HoverHandler {
    id: hover
  }

  Image {
    readonly property int size: Math.round(Theme.fontSize * 1.33)

    Layout.preferredWidth: size
    Layout.preferredHeight: size
    sourceSize: Qt.size(size, size)
    fillMode: Image.PreserveAspectFit
    visible: root.imagePath !== ""
    source: root.imagePath

    layer.enabled: !hover.hovered
    layer.effect: MultiEffect {
      saturation: -1.0
      colorization: 0.6
      colorizationColor: root.section_color || Theme.ui.fg
    }
  }

  Text {
    font.pointSize: Theme.fontSize
    text: root.icon
    visible: root.icon !== ""
    color: root.section_color
    font.family: Theme.iconFont
  }

  Text {
    font.pointSize: Theme.fontSize
    text: root.text
    visible: root.text !== ""
    color: root.section_color
    font.family: Theme.textFont
  }
}
