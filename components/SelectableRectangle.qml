import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  default property alias content: row.data
  property string text1;
  property string text2;
  property string text3;
  property bool selected: false;

  required property var clickFunction;
  property var hoverFunction;

  Layout.fillWidth: true
  implicitHeight: row.implicitHeight + 21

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

  RowLayout {
    id: row
    anchors.fill: parent
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    spacing: 8

    Text {
      text: text1 ?? ""
      color: Theme.ui.fg ?? ""
    }

    Text {
      Layout.fillWidth: true
      text: text2 ?? ""
      color: Theme.ui.fg ?? ""
    }

    Text {
      Layout.fillWidth: true
      text: text3 ?? ""
      color: Theme.ui.fg ?? ""
    }
  }
}

