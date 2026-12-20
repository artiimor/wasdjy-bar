import Quickshell
import QtQuick
import QMLTermWidget 2.0
import QtQuick.Controls
import qs.config
import qs.components

// TODO addapt theme colors
// TODO close program when it is closed
PopUpPanel {
  property real customWidth: 900
  property real customHeight: 700
  property var program: "/user/bin/btop"

  implicitWidth: Theme.s(customWidth)
  implicitHeight: Theme.s(customHeight)

  QMLTermWidget {
    id: terminal
    anchors.fill: parent
    font.family: Theme.textFont
    font.pointSize: Theme.fontSize
    session: QMLTermSession{
      id: mainsession
      shellProgram: program
      onFinished: console.log("program Finished!")
    }
    onTerminalUsesMouseChanged: console.log(terminalUsesMouse);
    onTerminalSizeChanged: console.log(terminalSize);
    Component.onCompleted: mainsession.startShellProgram();
  }

  Component.onCompleted: terminal.forceActiveFocus();
}
