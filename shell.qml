import Quickshell
import QtQuick
import qs.components
import qs.widgets

PanelWindow {
  id: toplevel

  anchors { top: true; left: true; right: true }
  implicitHeight: 30
  color: "white"
  margins.top: 10

  Pill{
    anchors.centerIn: parent

    Clock{
      anchors.centerIn: parent
    }
  }

  // AudioPill{
  //   anchors.right: parent.right
  // }

  // Workspaces {
  //   anchors.left: parent.left
  //   anchors.verticalCenter: parent.verticalCenter
  //   anchors.leftMargin: 20
  // }
}
