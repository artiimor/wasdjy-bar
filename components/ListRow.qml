import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  id: root
  property string icon: ""
  property string label: ""
  property string subtitle: ""
  property string trailingIcon: ""
  property string imagePath: ""
  property color textColor: Theme.ui.fg ?? ""
  property color iconColor: textColor
  property bool highlighted: false
  property color trailingColor: Theme.ui.muted ?? ""
  property real labelOpacity: 1

  required property var clickFunction

  Layout.fillWidth: true
  implicitHeight: content.implicitHeight + 2 * Theme.spaceMd
  radius: Panel.globalRadius
  color: (hover.hovered || highlighted) ? Theme.ui.launcherSel ?? "" : "transparent"

  HoverHandler {
    id: hover
    acceptedDevices: PointerDevice.mouse | PointerDevice.TouchPad
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: root.clickFunction()
  }

  RowLayout {
    id: content
    anchors.fill: parent
    anchors.leftMargin: Theme.spaceLg
    anchors.rightMargin: Theme.spaceLg
    spacing: Theme.spaceMd

    Text {
      visible: root.icon !== ""
      text: root.icon
      font.pointSize: Theme.fontSize
      font.family: Theme.iconFont
      color: root.iconColor
    }

    Image {
      readonly property int size: Math.round(Theme.fontSize * 1.33)

      visible: root.imagePath !== ""
      source: root.imagePath
      Layout.preferredWidth: size
      Layout.preferredHeight: size
      sourceSize: Qt.size(size, size)
      fillMode: Image.PreserveAspectFit
      opacity: root.labelOpacity
    }

    Text {
      Layout.fillWidth: true
      text: root.label
      elide: Text.ElideRight
      font.pointSize: Theme.fontSize
      font.family: Theme.textFont
      color: root.textColor
      opacity: root.labelOpacity
    }

    Text {
      visible: root.subtitle !== ""
      text: root.subtitle
      font.pointSize: Theme.fontSize * 0.85
      font.family: Theme.textFont
      color: root.trailingColor
    }

    Text {
      visible: root.trailingIcon !== ""
      text: root.trailingIcon
      font.pointSize: Theme.fontSize
      font.family: Theme.iconFont
      color: root.trailingColor
    }
  }
}
