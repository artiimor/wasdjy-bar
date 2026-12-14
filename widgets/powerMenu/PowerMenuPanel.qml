import QtQuick
import QtQuick.Layouts
import qs.services.launcher
import qs.services
import qs.components

MultiOptionPanel {
  visible_name: "powermenu"

  onVisibleChanged: if (visible) {
    options.currentIndex = 0
    options.forceActiveFocus()
  }
  function closePowerMenu() {
    Panel.activatePanel("shell")
  }

  SelectableList {
    id: options
    Layout.fillWidth: true
    Layout.preferredHeight: contentHeight
    model: [
      { name: "lock", run: () => PowerMenu.lock() },
      { name: "suspend", run: () => PowerMenu.suspend() },
      { name: "restart", run: () => PowerMenu.reboot() },
      { name: "turn off", run: () => PowerMenu.turnOff() },
      { name: "close session", run: () => PowerMenu.closeSession() }
    ]
    onActivated: (option) => {
      closePowerMenu()
      option.run()
    }
    onDismissed: closePowerMenu()
  }
}
