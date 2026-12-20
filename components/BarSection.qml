import QtQuick
import QtQuick.Layouts
import qs.config

RowLayout {
  id: root
  property string icon: ""
  property string text: ""
  property string section_color: ""

  Text {
    text: root.icon
    visible: root.icon !== ""
    color: root.section_color
    font.family: Theme.iconFont
  }

  Text {
    text: root.text
    visible: root.text !== ""
    color: root.section_color
    font.family: Theme.textFont
  }
}
