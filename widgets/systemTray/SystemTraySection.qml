import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.SystemTray
import qs.services
import qs.components
import qs.config

Section {
  id: root
  visible: true
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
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
}
