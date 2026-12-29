import QtQuick
import qs.components
import qs.config
import qs.services.notifications

Section {
  implicitWidth: Theme.s(280)
  implicitHeight: card.implicitHeight

  NotificationCard {
    id: card
    anchors.fill: parent
    color: "transparent"
    notification: Notification.current
  }
}
