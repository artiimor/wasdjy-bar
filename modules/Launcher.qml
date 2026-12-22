import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.components
import qs.services.launcher
import qs.services
import qs.config


PopUpPanel {
  id: root
  implicitHeight: Theme.s(400)

  ColumnLayout {
    anchors.fill: parent
    anchors.margins: 16
    spacing: Theme.s(8)
    onVisibleChanged: if (visible) searchField.forceActiveFocus()
    function closeLauncher(){
        appList.currentIndex = 0
        searchField.text = ""
        Panel.activatePanel("shell")
    }

    TextField {
      id: searchField
      Keys.forwardTo: [appList]
      Layout.fillWidth: true
      placeholderText: qsTr("search...")
      onTextChanged: Desktop.filter = text
      color: Theme.ui.fg ?? ""
      placeholderTextColor: Qt.alpha(Theme.ui.fg ?? "transparent", 0.5)
      font.pixelSize: Theme.s(15)
      font.family: Theme.textFont
      leftPadding: Theme.s(12)
      rightPadding: Theme.s(12)
      topPadding: Theme.s(10)
      bottomPadding: Theme.s(10)
      background: Rectangle {
        color: Theme.ui.launcherBg ?? ""
        radius: Panel.globalRadius
        border.width: 1
        border.color: Theme.ui.accent ?? ""
      }
    }

    SelectableList {
      id: appList
      Layout.fillWidth: true
      Layout.fillHeight: true
      model: Desktop.apps
      onActivated: (app) => {
        Desktop.runApp(app)
        parent.closeLauncher()
      }
      onDismissed: parent.closeLauncher()
    }
  }
}
