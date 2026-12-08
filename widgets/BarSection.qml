import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

RowLayout {
  id: root
  property string icon: ""
  property string text: ""
  property string section_color: ""

  Text {
    text: root.icon
    color: root.section_color
    font.family: "JetBrainsMono Nerd Font"
  }

  Text {
    text: root.text
    color: root.section_color
    font.family: "JetBrainsMono Nerd Font"
  }

  MouseArea {
    onClicked: bluetooth_panel.visible = !bluetooth_panel.visible
    anchors.fill: parent
  }

  BluetoothPanel {
    id: bluetooth_panel
    anchor.item: root
  }
}
