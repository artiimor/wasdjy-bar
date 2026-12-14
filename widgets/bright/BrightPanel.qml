import QtQuick
import qs.components
import qs.services

PopUpPanel {
  visible_name: "bright"
  implicitHeight: 60

  IconSlider {
    anchors.verticalCenter: parent.verticalCenter
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    icon: Bright.getIcon()
    value: Bright.getActualBright()
    onMoved: (value) => Bright.setBrightByPercentaje(value)
  }
}
