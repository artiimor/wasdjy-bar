import Quickshell
import QtQuick
import QtQuick.Controls
import qs.config
import qs.services

PopupWindow {
  default property alias content: background.data
  color: "transparent"
  anchor.margins.bottom: -15
  anchor.edges: Edges.Bottom
  anchor.gravity: Edges.Bottom
  implicitWidth: 300
  implicitHeight: 120
  visible: false

  Rectangle {
    id: background
    anchors.fill: parent
    color: Theme.ui.launcherBg
    border.color: Theme.ui.fg
    border.width: 1
    radius: 5
  }
}

