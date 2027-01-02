import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import QtQuick.Controls
import qs.services.notifications
import qs.config

MultiOptionPanel {
  visible_name: "notification"
  title: I18n.tr("notifications.title")
  enabledCheck: Notification.showNotifications
  changingFunction: function() { Notification.onOffShowNotifications() }
  customWidth: Theme.s(500)
  actionIcon: "\uf1f8"
  actionActive: notificationList.count > 0
  actionFunction: function() { Notification.dismissAll() }

  ListView {
    id: notificationList
    Layout.fillWidth: true
    Layout.preferredHeight: Math.min(contentHeight, 300) 
    clip: true
    spacing: Theme.spaceMd
    model: Notification.trackedNotifications.values
    ScrollBar.vertical: ScrollBar {
      policy: ScrollBar.AsNeeded
    }

    delegate: NotificationCard {
      required property var modelData
      width: ListView.view.width
      color: Theme.ui.surface ?? ""
      notification: modelData

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mouse => {
          if (mouse.button === Qt.RightButton) modelData.dismiss()
          else if (Notification.open(modelData)) Panel.activatePanel("notification")
        }
      }
    }
  }
}

