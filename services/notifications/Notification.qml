pragma Singleton

import Quickshell
import Quickshell.Services.Notifications
import QtQuick
import Quickshell.Hyprland
import qs.services
import qs.services.launcher

Singleton {
  id: root
  property var current: null
  property var backupPanel: ""
  property var server: notifications
  property var trackedNotifications: notifications.trackedNotifications
  property var showNotifications: true

  NotificationServer {
    id: notifications
    actionsSupported: true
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

  function open(notification) {
    if (!notification) return false
    const action = notification.actions.find(a => a.identifier === "default")
    const topLevel = findTopLevel(notification)
    if (!action && !topLevel) return false

    if (topLevel) Dock.focusWithoutWarp(topLevel)
    if (action) action.invoke()
    else notification.dismiss()
    return true
  }

  function findTopLevel(notification) {
    const names = [notification.desktopEntry, notification.appName]
      .filter(name => name)
      .map(name => name.toLowerCase())
    return Hyprland.toplevels.values.find(topLevel =>
      names.includes(topLevel.wayland?.appId?.toLowerCase()))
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
