import QtQuick
import QtQuick.Layouts
import qs.config

PopUpPanel {
  id: root
  property var enabledCheck: undefined;
  property var changingFunction: null;
  default property alias content: column.data

  implicitHeight: column.implicitHeight + Theme.s(32)

  ColumnLayout {
    id: column
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    anchors.topMargin: Theme.s(16)
    spacing: Theme.s(8)

    SwitchButton {
      visible: root.enabledCheck !== undefined
      enabledCheck: root.enabledCheck ?? true
      changingFunction: root.changingFunction ?? function() { return; }
    }
  }
}

