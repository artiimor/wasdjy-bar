import QtQuick
import QtQuick.Layouts
import qs.services
import qs.widgets

PopUpPanel {
  visible_name: "wifi"
  implicitHeight: column.implicitHeight + 32

  ColumnLayout {
    id: column
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    anchors.topMargin: 16
    spacing: 8

  }
}

