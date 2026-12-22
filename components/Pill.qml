import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  default property alias content: holder.data
  property int extraHeight: Theme.s(10)

  // animation
  clip: true
  Behavior on implicitWidth {
    NumberAnimation { duration: 250; easing.type: Easing.OutCubic }
  }
  Behavior on implicitHeight {
    NumberAnimation { duration: 250; easing.type: Easing.OutCubic }
  }
  Behavior on radius {
    NumberAnimation { duration: 250; easing.type: Easing.OutCubic }
  }

  color: Theme.ui.bg ?? ""
  implicitWidth: holder.implicitWidth + 2 * Theme.spaceSm
  implicitHeight: holder.implicitHeight + extraHeight
  radius: Panel.globalRadius // Math.min(height / 2, 15)

  RowLayout {
    id: holder
    anchors.centerIn: parent
    spacing: Theme.spaceXl
  }
}
