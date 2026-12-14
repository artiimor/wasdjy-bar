import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import qs.config
import qs.services

MultiOptionPanel {
  visible_name: "themes"
  customWidth: 1200

  onVisibleChanged: if (visible) themeList.forceActiveFocus()
  function closeThemeSelector(){
    themeList.currentIndex = 0
    Panel.activatePanel("shell")
  }

  // TODO Move to a common place with launcher! 
  Keys.onPressed: (event) => {
    if (event.key == Qt.Key_H) {
      themeList.currentIndex = Math.max(0, themeList.currentIndex - 1)
      event.accepted = true;
    }
    if (event.key == Qt.Key_L) {
      themeList.currentIndex = Math.min(themeList.count + 1, themeList.currentIndex + 1)
      event.accepted = true;
    }
    if (event.key == Qt.Key_Return) {
      Theme.changeTheme(themeList.currentItem.jsonData.dir)
      closeThemeSelector()
    }
    if (event.key == Qt.Key_Escape) {
      closeThemeSelector()
    }
  }

  // TODO extract to common component if possible. With launcher
  ListView {
    id: themeList
    Layout.fillWidth: true
    Layout.preferredHeight: 190
    orientation: ListView.Horizontal
    clip: true
    spacing: 8
    currentIndex: 0
    highlightFollowsCurrentItem: true
    focus: true
    boundsBehavior: Flickable.StopAtBounds
    model: Theme.allThemesDataJson
    highlightMoveDuration: 150
    highlightMoveVelocity: -1

    delegate: SelectableRectangle {
      id: entry

      required property int index
      required property var modelData
      property var jsonData: JSON.parse(modelData)
      text1: ""

      width: content.implicitWidth + 24
      height: ListView.view.height
      selected: entry.ListView.isCurrentItem
      hoverFunction: function() { themeList.currentIndex = entry.index }
      clickFunction: function() { Theme.changeTheme(entry.jsonData.dir) }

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

        Rectangle {
          anchors.horizontalCenter: parent.horizontalCenter
          width: dots.implicitWidth + 16
          height: dots.implicitHeight + 10
          radius: height / 2
          color: entry.jsonData.bg
          border.width: 1
          border.color: Theme.ui.muted

          Row {
            id: dots
            anchors.centerIn: parent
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
      }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Theme.changeTheme(entry.jsonData.dir)
      }
    }
  }
}
