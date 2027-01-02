import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services
import QtQuick.Effects

Rectangle {
  default property alias content: row.data
  property string text1;
  property string text2;
  property string text3;
  property int text1Width: 0
  property string imagePath: "";
  property bool selected: false;

  required property var clickFunction;
  property var hoverFunction;

  Layout.fillWidth: true
  implicitHeight: row.implicitHeight + 2 * Theme.spaceLg

  color: (mouse.hovered || selected)? Theme.ui.launcherSel ?? "" : Theme.ui.bg ?? ""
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
    anchors.leftMargin: Theme.spaceLg
    anchors.rightMargin: Theme.spaceLg
    spacing: Theme.spaceMd

    Image {
      readonly property int size: Math.round(Theme.fontSize * 1.5)

      Layout.preferredWidth: size
      Layout.preferredHeight: size
      sourceSize: Qt.size(size, size)
      fillMode: Image.PreserveAspectFit
      visible: imagePath != undefined
      source: imagePath

      layer.enabled: true
      layer.effect: MultiEffect {
        saturation: -1.0
        colorization: 0.6
        colorizationColor: Theme.ui.fg
      }
    }

    Text {
      font.pointSize: Theme.fontSize
      font.family: Theme.textFont
      Layout.preferredWidth: text1Width > 0 ? text1Width : implicitWidth
      text: text1 ?? ""
      color: Theme.ui.fg ?? ""
    }

    Text {
      font.pointSize: Theme.fontSize
      font.family: Theme.textFont
      Layout.fillWidth: true
      text: text2 ?? ""
      elide: Text.ElideRight
      color: Theme.ui.fg ?? ""
    }

    Text {
      font.pointSize: Theme.fontSize
      font.family: Theme.textFont
      Layout.fillWidth: true
      text: text3 ?? ""
      visible: text !== ""
      color: Theme.ui.fg ?? ""
    }
  }
}

