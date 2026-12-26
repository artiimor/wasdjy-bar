import Quickshell
import QtQuick
import QMLTermWidget 2.0
import QtQuick.Controls
import qs.config
import qs.services

PopUpPanel {
  id: tui

  property real customWidth: 1000
  property real customHeight: 800
  property var program: "/usr/bin/btop"

  implicitWidth: Theme.s(customWidth)
  implicitHeight: Theme.s(customHeight)

  Loader {
    active: parent.visible
    anchors.fill: parent

    sourceComponent: QMLTermWidget {
      id: terminal
      anchors.fill: parent
      colorScheme: Theme.currentTheme
      font.family: Theme.textFont
      font.pointSize: Theme.fontSize
      session: QMLTermSession{
        id: mainsession
        shellProgram: program
        // callLater: closing unloads this terminal, so wait for the signal to return
        onFinished: Qt.callLater(tui.close)
      }
      Component.onCompleted: function() {
        mainsession.startShellProgram();
        forceActiveFocus();
      }
    }
  }

  function close() {
    if (Panel.activeSection === visible_name) {
      Panel.activeSection = Panel.activeMode;
    }
  }
}
