import Quickshell
import QtQuick
import QMLTermWidget 2.0
import QtQuick.Controls
import qs.config

// TODO addapt theme colors
// TODO close program when it is closed
// TODO fix previous problem with a loader!
PopUpPanel {
  property real customWidth: 900
  property real customHeight: 700
  property var program: "/usr/bin/btop"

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
    Component.onCompleted: mainsession.startShellProgram();
  }

  Component.onCompleted: terminal.forceActiveFocus();
}
