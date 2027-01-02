import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs.services.launcher
import qs.services
import qs.components
import qs.config

MultiOptionPanel {
  // TODO extract common logic with power menu
  visible_name: "binds"

  onVisibleChanged: if (visible) {
    searchField.text = ""
    options.currentIndex = 0
    searchField.forceActiveFocus()
  }
  function closePowerMenu() {
    Panel.activatePanel("shell")
  }

  TextField {
    id: searchField
    Layout.fillWidth: true
    Keys.forwardTo: [options]
    placeholderText: I18n.tr("common.search")
    onTextChanged: options.currentIndex = 0
    color: Theme.ui.fg ?? ""
    placeholderTextColor: Qt.alpha(Theme.ui.fg ?? "transparent", 0.5)
    font.pixelSize: Theme.s(15)
    font.family: Theme.textFont
    padding: Theme.spaceLg
    background: Rectangle {
      color: Theme.ui.launcherBg ?? ""
      radius: Panel.globalRadius
      border.width: 1
      border.color: Theme.ui.accent ?? ""
    }
  }

  SelectableList {
    id: options
    Layout.fillWidth: true
    Layout.preferredHeight: Math.min(contentHeight, Theme.s(400))
    model: (Binds.binds ?? []).filter(b =>
      (b.name + " " + b.description).toLowerCase().includes(searchField.text.toLowerCase()))
    text1Width: Theme.s(220)
    onActivated: (option) => {
      closePowerMenu()
    }
    onDismissed: closePowerMenu()
  }
}
