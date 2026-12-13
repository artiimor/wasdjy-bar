import QtQuick
import QtQuick.Layouts
import qs.services
import QtQuick.Controls
import qs.components
import qs.config

MultiOptionPanel {
  visible_name: "themes"

  ListView {
    id: themeList
    Layout.fillWidth: true
    Layout.preferredHeight: Math.min(contentHeight, 300) 
    clip: true
    spacing: 8
    model: Theme.allThemesDataJson
    ScrollBar.vertical: ScrollBar {
      policy: ScrollBar.AsNeeded
    }

    delegate: ColumnLayout {
      id: entry
      required property var modelData
      property var jsonData: JSON.parse(modelData)
      width: ListView.view.width
      spacing: 4

      SelectableRectangle {
        text1: ""
        text2: jsonData.name
        clickFunction: function() {
          Theme.changeTheme(jsonData.dir)
        }
      }
    }
  }
}
