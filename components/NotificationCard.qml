import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  id: root
  property var notification: null

  implicitHeight: content.implicitHeight + 2 * Theme.spaceLg
  radius: Panel.globalRadius

  RowLayout {
    id: content
    anchors.fill: parent
    anchors.margins: Theme.spaceLg
    spacing: Theme.spaceLg

    Rectangle {
      Layout.preferredWidth: Theme.s(36)
      Layout.preferredHeight: Theme.s(36)
      radius: Panel.globalRadius
      color: Theme.ui.launcherSel ?? ""

      Text {
        anchors.centerIn: parent
        text: "\uf27b"
        font.pointSize: Theme.fontSize * 1.2
        font.family: Theme.iconFont
        color: Theme.ui.accent2 ?? ""
      }
    }

    ColumnLayout {
      Layout.fillWidth: true
      spacing: Theme.spaceXs

      RowLayout {
        spacing: Theme.spaceLg

        Text {
          Layout.fillWidth: true
          text: root.notification?.summary ?? ""
          textFormat: Text.PlainText
          elide: Text.ElideRight
          font.pointSize: Theme.fontSize
          font.family: Theme.textFont
          color: Theme.ui.fg ?? ""
        }
      }

      Text {
        Layout.fillWidth: true
        visible: text !== ""
        text: root.notification?.body ?? ""
        textFormat: Text.PlainText
        elide: Text.ElideRight
        maximumLineCount: 1
        font.pointSize: Theme.fontSize * 0.9
        font.family: Theme.textFont
        color: Theme.ui.fg ?? ""
        opacity: 0.8
      }
    }
  }
}
