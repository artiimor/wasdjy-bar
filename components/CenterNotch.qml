import QtQuick
import qs.services

Item {
  id: root
  required property Item target
  property bool mirrored: false

  NotchShape {
    target: root.target; mirrored: root.mirrored
    visible: Panel.globalRadius > 0
  }
  StraightNotchShape {
    target: root.target; mirrored: root.mirrored
    visible: Panel.globalRadius <= 0
  }
}
