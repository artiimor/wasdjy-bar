import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import qs.config

Section {
  id: root
  visible: Power.hasBattery && getVisibility()
  implicitWidth: row.implicitWidth
  implicitHeight: row.implicitHeight

  RowLayout {
    id: row
    BarSection {
      section_color: Theme.ui.fg ?? ""
      icon: Power.getIcon()
      // text: Math.round(Power.powerPercentage * 100) + "%"
    }
  }
}
