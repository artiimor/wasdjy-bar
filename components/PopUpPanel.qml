import QtQuick
import Quickshell
import qs.config
import qs.services

Item {
  default property alias content: background.data
  property var visible_name: ""
  property int customWidth: Theme.s(300)

  implicitWidth: customWidth
  implicitHeight: Theme.s(120)
  visible: getVisibility()

  Rectangle {
    id: background
    anchors.fill: parent
    color: Theme.ui.launcherBg ?? ""
    radius: Panel.globalRadius
  }

  function getVisibility() {
    return Panel.sectionFor(QsWindow.window?.screen?.name) === visible_name;
  }
}

