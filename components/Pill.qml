import QtQuick
import QtQuick.Layouts
import qs.config
import qs.services

Rectangle {
  default property alias content: holder.data
  property int extraHeight: Theme.s(10)

  // Edge that stays still while the pill resizes: Qt.AlignLeft, AlignRight or AlignHCenter
  property int contentAlignment: Qt.AlignHCenter
  property bool pinBottom: false
  property int minimumWidth: 0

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
  implicitWidth: Math.max(minimumWidth, holder.implicitWidth + 2 * Theme.spaceSm)
  implicitHeight: holder.implicitHeight + extraHeight
  radius: Panel.globalRadius // Math.min(height / 2, 15)

  RowLayout {
    id: holder
    // pinned to the top and to the fixed edge, so only the shape moves
    y: pinBottom
      ? parent.height - height - Math.round(extraHeight / 2)
      : Math.round(extraHeight / 2)
    x: {
      if (contentAlignment === Qt.AlignLeft) return Theme.spaceSm
      if (contentAlignment === Qt.AlignRight) return parent.width - width - Theme.spaceSm
      return Math.round((parent.width - width) / 2)
    }
    spacing: Theme.spaceXl
  }
}
