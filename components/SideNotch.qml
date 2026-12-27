import QtQuick
import qs.services

Item {
  id: root
  required property Item target
  property bool mirrored: false

  LateralNotchShape {
    target: root.target; mirrored: root.mirrored
    visible: Panel.globalRadius > 0
  }
  StraightLateralNotchShape {
    target: root.target; mirrored: root.mirrored
    visible: Panel.globalRadius <= 0
  }
}
