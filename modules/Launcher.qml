import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.components
import qs.services.launcher
import qs.services
import qs.config


PopUpPanel {
  id: root
  implicitHeight: 400

  ColumnLayout {
    anchors.fill: parent
    anchors.margins: 16
    spacing: 8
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
      font.pixelSize: 15
      leftPadding: 12
      rightPadding: 12
      topPadding: 10
      bottomPadding: 10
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
