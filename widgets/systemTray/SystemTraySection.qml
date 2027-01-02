import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.SystemTray
import qs.services
import qs.components
import qs.config

Section {
  id: root
  property bool expanded: false

  visible: SystemTray.items.values.length > 0
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    spacing: root.expanded ? Theme.spaceMd : Theme.spaceXl

    RowLayout {
      visible: root.expanded
      spacing: Theme.spaceXl

      Repeater {
        model: SystemTray.items.values

        BarSection {
          id: app
          required property SystemTrayItem modelData

          section_color: Theme.ui.fg ?? ""
          imagePath: modelData.icon

          HoverHandler {
            cursorShape: Qt.PointingHandCursor
          }

          TapHandler {
            onTapped: {
              if (app.modelData.onlyMenu && app.modelData.hasMenu) Panel.toggleTray(app.modelData)
              else app.modelData.activate()
            }
          }

          TapHandler {
            acceptedButtons: Qt.RightButton
            onTapped: if (app.modelData.hasMenu) Panel.toggleTray(app.modelData)
          }
        }
      }
    }

    // i want it next to my options
    BarSection {
      section_color: Theme.ui.fg ?? ""
      icon: root.expanded ? "\ueab6" : "\ueab5"

      HoverHandler {
        cursorShape: Qt.PointingHandCursor
      }

      TapHandler {
        onTapped: root.expanded = !root.expanded
      }
    }
  }
}
