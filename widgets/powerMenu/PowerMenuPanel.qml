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
      { name: I18n.tr("power.lock"), run: () => PowerMenu.lock() },
      { name: I18n.tr("power.suspend"), run: () => PowerMenu.suspend() },
      { name: I18n.tr("power.restart"), run: () => PowerMenu.reboot() },
      { name: I18n.tr("power.turnOff"), run: () => PowerMenu.turnOff() },
      { name: I18n.tr("power.closeSession"), run: () => PowerMenu.closeSession() }
    ]
    onActivated: (option) => {
      closePowerMenu()
      option.run()
    }
    onDismissed: closePowerMenu()
  }
}
