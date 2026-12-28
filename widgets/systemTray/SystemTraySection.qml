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
    spacing: root.expanded ? Theme.spaceM : Theme.spaceXl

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
            onDoubleTapped: app.modelData.activate()
          }

          TapHandler {
            acceptedButtons: Qt.RightButton
            onTapped: point => {
              const p = app.mapToItem(null, point.position.x, point.position.y)
              app.modelData.display(app.QsWindow.window, p.x, p.y)
            }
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
