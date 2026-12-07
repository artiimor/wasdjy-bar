import Quickshell
import QtQuick

PanelWindow {
  anchors { top: true; left: true; right: true }
  implicitHeight: 30
  color: "#1e1e2e"

  Clock{
    anchors.centerIn: parent
  }


  AudioPill{
    anchors.right: parent.right
  }

  Workspaces {
    anchors.left: parent.left
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: 20
  }
}
