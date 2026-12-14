import QtQuick
import QtQuick.Layouts
import qs.services.launcher
import QtQuick.Controls
import qs.components

MultiOptionPanel {
  visible_name: "powermenu"

  SelectableRectangle {
    text1: "lock"
    clickFunction: function() { PowerMenu.lock() }
  }

  SelectableRectangle {
    text1: "suspend"
    clickFunction: function() { PowerMenu.suspend() }
  }

  SelectableRectangle {
    text1: "restart"
    clickFunction: function() { PowerMenu.restart() }
  }

  SelectableRectangle {
    text1: "turn off"
    clickFunction: function() { PowerMenu.turnOff() }
  }

  SelectableRectangle {
    text1: "reboot"
    clickFunction: function() { PowerMenu.reboot() }
  }

  SelectableRectangle {
    text1: "close session"
    clickFunction: function() { PowerMenu.closeSession() }
  }
}
