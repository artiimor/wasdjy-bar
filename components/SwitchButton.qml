import QtQuick
import QtQuick.Controls
import qs.config

Switch {
  required property bool enabledCheck;
  required property var changingFunction;

  id: sw
  text: qsTr("On/Off")
  checked: enabledCheck
  onClicked: changingFunction()
  contentItem: Text {
    font.pointSize: Theme.fontSize
    font.family: Theme.textFont
    text: sw.text
    color: Theme.ui.fg ?? "white"
    leftPadding: sw.indicator.width + Theme.spaceMd
    verticalAlignment: Text.AlignVCenter
  }

  indicator: Rectangle {
    implicitWidth: Theme.s(38); implicitHeight: Theme.s(22); radius: Theme.s(11)
    color: sw.checked ? Theme.ui.accent ?? "" : Theme.ui.surface ?? ""
    border.color: Theme.ui.border ?? "white"
    Behavior on color { ColorAnimation { duration: 120 } }
    Rectangle {
      width: Theme.s(18)
      height: Theme.s(18)
      radius: Theme.s(9)
      y: 2
      x: sw.checked ? parent.width - width - 2 : 2
      color: Theme.ui.fg ?? ""
      Behavior on x { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
    }
  }
}

