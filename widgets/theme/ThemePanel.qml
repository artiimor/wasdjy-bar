import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import qs.config

MultiOptionPanel {
  visible_name: "themes"
  customWidth: 1200

  ListView {
    id: themeList
    Layout.fillWidth: true
    Layout.preferredHeight: 190
    orientation: ListView.Horizontal
    clip: true
    spacing: 8
    boundsBehavior: Flickable.StopAtBounds
    model: Theme.allThemesDataJson

    delegate: Rectangle {
      id: entry
      required property var modelData
      property var jsonData: JSON.parse(modelData)

      width: content.implicitWidth + 24
      height: ListView.view.height
      radius: Panel.globalRadius
      color: (hover.hovered) ? Theme.ui.launcherSel : Theme.ui.launcherBg

      HoverHandler { id: hover }

      Column {
        id: content
        anchors.centerIn: parent
        spacing: 6

        Image {
          anchors.horizontalCenter: parent.horizontalCenter
          visible: source != ""
          width: 220
          height: 124
          source: entry.jsonData.image ? "file://" + entry.jsonData.image : ""
          fillMode: Image.PreserveAspectCrop
          sourceSize.width: 440
          asynchronous: true
        }

        Text {
          anchors.horizontalCenter: parent.horizontalCenter
          text: entry.jsonData.name
          color: Theme.ui.fg
        }

        Row {
          anchors.horizontalCenter: parent.horizontalCenter
          spacing: 4

          Repeater {
            model: entry.jsonData.colors

            Rectangle {
              required property string modelData
              width: 10
              height: 10
              radius: 5
              color: modelData
            }
          }
        }
      }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Theme.changeTheme(entry.jsonData.dir)
      }
    }
  }
}
