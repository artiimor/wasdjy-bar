import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  id: root
  property string text;
  property bool selected: false;

  Layout.fillWidth: true
  implicitHeight: label.height + 2 * Theme.spaceMd
  border.width: 1
  border.color: Theme.ui.accent2

  required property var clickFunction;
  property var hoverFunction;

  color: (mouse.hovered || selected)? Theme.ui.launcherSel ?? "" : Theme.ui.launcherBg ?? ""
  radius: Panel.globalRadius

  HoverHandler {
    id: mouse
    acceptedDevices: PointerDevice.mouse | PointerDevice.TouchPad
    onHoveredChanged: if (hoverFunction) hoverFunction()
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: clickFunction()
  }

  Text {
    font.pointSize: Theme.fontSize
    font.family: Theme.textFont
    id: label
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    anchors.fill: parent

    text: root.text ?? ""
    color: Theme.ui.fg ?? ""
  }
}
