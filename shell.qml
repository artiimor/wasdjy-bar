import Quickshell
import QtQuick
import Quickshell.Hyprland

PanelWindow {
  anchors { top: true; left: true; right: true }
  implicitHeight: 30
  color: "#1e1e2e"

  Clock{}

  Workspaces {}
}
