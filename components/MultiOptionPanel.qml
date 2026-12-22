import QtQuick
import QtQuick.Layouts
import qs.config

PopUpPanel {
  id: root
  property var enabledCheck: undefined;
  property var changingFunction: null;
  property string title: ""
  property string actionIcon: ""
  property bool actionActive: false
  property var actionFunction: null
  default property alias content: column.data

  implicitHeight: column.implicitHeight + 2 * Theme.spaceXl

  ColumnLayout {
    id: column
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    anchors.topMargin: Theme.spaceXl
    spacing: Theme.spaceMd

    PanelHeader {
      visible: root.title !== ""
      Layout.fillWidth: true
      Layout.leftMargin: Theme.spaceSm
      Layout.rightMargin: Theme.spaceSm
      title: root.title
      actionIcon: root.actionIcon
      actionActive: root.actionActive
      actionFunction: root.actionFunction
      enabledCheck: root.enabledCheck
      changingFunction: root.changingFunction
    }

    SwitchButton {
      visible: root.title === "" && root.enabledCheck !== undefined
      enabledCheck: root.enabledCheck ?? true
      changingFunction: root.changingFunction ?? function() { return; }
    }
  }
}

