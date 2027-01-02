pragma Singleton

import qs.config
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

Singleton {
  property var activeSection: "shell"
  property var idleIndex: 0
  property var idleModes: ["shell", "music", "singleNotification"]
  property var lastActiveSection: undefined
  property var nonSelectableIdleModes: ["singleNotification"]
  property var activeMode: idleModes[idleIndex]
  property var temporalBackupMode: ""
  property int globalRadius: Theme.s(8) // For good looking have it as a multiple of hyprland window radius

  readonly property int notchFlareRadius: Math.round(globalRadius * 0.7)
  readonly property int notchCornerRadius: globalRadius
  readonly property real notchSmoothing: 0.62
  property string activeScreen: ""
  property bool passive: false
  property var trayItem: null
  property var sidePanels: ["audio", "bluetooth", "wifi", "bright", "notification", "tray"]

  onActiveSectionChanged: activeScreen = panelActiveSectionIsInIdleMode()
    ? "" : (Hyprland.focusedMonitor?.name ?? "")

  function sectionFor(screenName) {
    if (panelActiveSectionIsInIdleMode() || screenName === activeScreen) {
      return activeSection;
    }
    return activeMode;
  }

  // What the centre pill shows: it ignores the panels opened in the side pill
  function centerSectionFor(screenName) {
    const section = sectionFor(screenName);
    return sidePanels.includes(section) ? activeMode : section;
  }

  function activatePanel(visible_name) {
    if (activeSection == visible_name && activeSection != "singleNotification") {
      activeSection = activeMode;
    } else {
      activeSection = visible_name
    }
  }

  // Same icon closes its menu, another icon swaps the content
  function toggleTray(item) {
    if (activeSection === "tray" && trayItem !== item) {
      trayItem = item
      return
    }
    trayItem = item
    activatePanel("tray")
  }

  function panelActiveSectionIsInIdleMode() {
    return idleModes.includes(activeSection)
  }

  function nextActiveMode() {
    if (idleIndex == idleModes.length - 2) { // TODO is 2 to not get singleNotification. I'm so fucking tired so it will work rn. keep this fucker an the end atm
      idleIndex = 0;
      return ;
    }

    idleIndex += 1;
  }

  IpcHandler {
    target: "panel"
    function toggle(name: string): void { activatePanel(name) }
  }
}

