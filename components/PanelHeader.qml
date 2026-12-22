import QtQuick
import QtQuick.Layouts
import qs.config

RowLayout {
  id: root
  property string title: ""
  property string actionIcon: ""
  property bool actionActive: false
  property var actionFunction: null
  property var enabledCheck: undefined
  property var changingFunction: null

  spacing: Theme.spaceLg

  Text {
    Layout.fillWidth: true
    Layout.alignment: Qt.AlignVCenter
    text: root.title
    elide: Text.ElideRight
    font.pointSize: Theme.fontSize * 1.1
    font.family: Theme.textFont
    font.bold: true
    color: Theme.ui.accent2 ?? ""
  }

  Item {
    Layout.alignment: Qt.AlignVCenter
    visible: root.actionIcon !== ""
    implicitWidth: actionText.implicitWidth + 2 * Theme.spaceSm
    implicitHeight: actionText.implicitHeight + 2 * Theme.spaceSm

    Text {
      id: actionText
      anchors.centerIn: parent
      text: root.actionIcon
      font.pointSize: Theme.fontSize
      font.family: Theme.iconFont
      color: root.actionActive ? Theme.ui.accent ?? "" : Theme.ui.muted ?? ""
      Behavior on color { ColorAnimation { duration: 120 } }
    }

    MouseArea {
      anchors.fill: parent
      cursorShape: Qt.PointingHandCursor
      onClicked: if (root.actionFunction) root.actionFunction()
    }
  }

  SwitchButton {
    Layout.alignment: Qt.AlignVCenter
    visible: root.enabledCheck !== undefined
    showLabel: false
    enabledCheck: root.enabledCheck ?? true
    changingFunction: root.changingFunction ?? function() { return; }
  }
}
