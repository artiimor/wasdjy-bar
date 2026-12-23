import QtQuick
import Quickshell
import qs.config
import qs.services

Text {
  font.pointSize: Theme.fontSize
  font.family: Theme.textFont
  property var visible_name: ""
  visible: getVisibility()

  MouseArea {
    onClicked: Panel.activatePanel("launcher")

    anchors.fill: parent
  }

  function getVisibility() {
    return Panel.centerSectionFor(QsWindow.window?.screen?.name) === visible_name;
  }

  text: Time.time
  color: Theme.ui.fg ?? ""
}
