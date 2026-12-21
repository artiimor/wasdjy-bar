import Quickshell
import QtQuick
import QMLTermWidget 2.0
import QtQuick.Controls
import qs.config

// TODO force keyboard focus

PopUpPanel {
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
        onFinished: console.log("program Finished!")
      }
      Component.onCompleted: mainsession.startShellProgram();
    }
  }

  Component.onCompleted: terminal.forceActiveFocus();
}
