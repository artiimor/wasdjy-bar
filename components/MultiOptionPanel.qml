import QtQuick
import QtQuick.Layouts
import qs.widgets

PopUpPanel {
  id: root
  property var enabledCheck: undefined;
  property var changingFunction: null;
  default property alias content: column.data

  implicitHeight: column.implicitHeight + 32

  ColumnLayout {
    id: column
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    anchors.topMargin: 16
    spacing: 8

    SwitchButton {
      visible: root.enabledCheck !== undefined
      enabledCheck: root.enabledCheck
      changingFunction: root.changingFunction
    }
  }
}

