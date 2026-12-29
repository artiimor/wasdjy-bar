pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick
import qs.services

Singleton {
  id: root
  property var current: null
  property var backupPanel: ""
  property var server: notifications
  property var trackedNotifications: notifications.trackedNotifications
  property var showNotifications: true

  NotificationServer {
    id: notifications
    onNotification: function(notification) {
      notification.tracked = true
      if (!showNotifications) return;
      current = notification
      if (Panel.activeSection != "singleNotification") {
        backupPanel = Panel.activeSection
      }

      if (Panel.idleModes.includes(Panel.activeSection)) {
        Panel.activatePanel("singleNotification")
      }

      timer.restart()
    }
  }

  Timer {
    id: timer
    interval: 5000; running: false; repeat: false
    onTriggered: if (Panel.activeSection == "singleNotification") Panel.activatePanel(backupPanel)
  }

  function dismissAll() {
    for (const notification of [...trackedNotifications.values]) {
      notification.dismiss()
    }
  }

  function onOffShowNotifications() {
    showNotifications = !showNotifications
  }
}
