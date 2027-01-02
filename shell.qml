//@ pragma UseQApplication
import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Pam
import qs.config
import qs.components
import qs.widgets
import qs.widgets.audio
import qs.widgets.bluetooth
import qs.widgets.wifi
import qs.widgets.bright
import qs.widgets.power
import qs.services
import qs.modules
import qs.widgets.controllers
import qs.modules.notifications
import qs.widgets.notifications
import qs.widgets.theme
import qs.widgets.powerMenu
import qs.widgets.files
import qs.widgets.dock
import qs.services.launcher
import QtQuick.Controls
import Quickshell.Wayland
import qs.widgets.systemTray
import qs.widgets.binds

ShellRoot {
  id: root

  property string errorMessage: ""
  property int attempts: 0

  Component.onCompleted: function() { // Need to initialize the singleton...
    NightMode.turnOffNightMode()
    ConfigFile.load()
  }

  Wallpaper {}

  PamContext {
    id: pamContext
    onCompleted: function(result) {
      if (result == PamResult.Success) {
        root.errorMessage = ""
        root.attempts = 0
        PowerMenu.locked = false
        return;
      }
      root.attempts++
      if (result == PamResult.Failed) {
        root.errorMessage = I18n.tr("lock.wrongPassword")
      } else if (result == PamResult.MaxTries) {
        root.errorMessage = I18n.tr("lock.maxTries")
      }
      start()
    }
    onError: {
      root.errorMessage = I18n.tr("lock.pamError")
    }
  }

  WlSessionLock {
    id: lock
    locked: PowerMenu.locked

 
    WlSessionLockSurface {
      color: "black"

      function submitPassword(password) {
        if (pamContext.responseRequired) {
          pamContext.respond(password)
        }
      }

      LockSurface {
        error: root.errorMessage
        attempts: root.attempts
        onSubmitted: password => submitPassword(password)
        onEdited: root.errorMessage = ""
      }
    }

    onLockedChanged: {
      if (lock.locked) {
        pamContext.start()
      }
    }
  }
 
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData
      id: topLevel
      readonly property bool panelOpenHere: !Panel.panelActiveSectionIsInIdleMode()
        && Panel.activeScreen === modelData.name
        && !Panel.passive
      WlrLayershell.keyboardFocus: panelOpenHere
        ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

      implicitHeight: screen.height
      anchors { top: true; left: true; right: true }
      color: "transparent"
      margins.top: 0
      exclusiveZone: Theme.s(33)
      mask: Region {
        Region { item: workspacesPill }
        Region { item: centerPill }
        Region { item: statusPill }
        Region { item: dockPill }
      }

      SideNotch {
        target: workspacesPill
      }

      Pill {
        id: workspacesPill
        anchors.top: parent.top
        anchors.left: parent.left
        contentAlignment: Qt.AlignLeft
        color: "transparent"
        Workspaces {}
      }

      SideNotch {
        target: statusPill
        mirrored: true
      }

      Pill {
        id: statusPill
        anchors.top: parent.top
        anchors.right: parent.right
        contentAlignment: Qt.AlignRight
        color: "transparent"

        ColumnLayout {
          spacing: Theme.spaceMd

          RowLayout {
            Layout.alignment: Qt.AlignRight
            spacing: Theme.spaceXl

            SystemTraySection {
            }

            PowerSection {
              visible: Power.hasBattery
            }
            BrightSection {
              visible: true
            }
            AudioSection {
              visible: true
            }
            BluetoothSection {
              visible: true
            }
            WifiSection {
              visible: true
            }
            NotificationSection {
              visible: true
            }
          }

          AudioPanel {
            visible_name: "audio"
            Layout.alignment: Qt.AlignRight
          }
          BluetoothPanel {
            visible_name: "bluetooth"
            Layout.alignment: Qt.AlignRight
          }
          WifiPanel {
            visible_name: "wifi"
            Layout.alignment: Qt.AlignRight
          }
          BrightPanel {
            visible_name: "bright"
            Layout.alignment: Qt.AlignRight
          }
          TrayPanel {
            visible_name: "tray"
            Layout.alignment: Qt.AlignRight
          }
          NotificationPanel {
            visible_name: "notification"
            Layout.alignment: Qt.AlignRight
          }
        }
      }

      CenterNotch {
        target: centerPill
      }

      Pill {
        id: centerPill
        minimumWidth: Theme.s(180)
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        border.width: 0

        Launcher {
          id: launcher
          visible_name: "launcher"
        }

        Music {
          id: music
          visible_name: "music"
        }

        SingleNotificationMessage {
          id: singleNotification
          visible_name: "singleNotification"
        }

        Clock {
          visible_name: "shell"
        }

        ThemePanel {
          id: themePanel
          visible_name: "themes"
        }

        PowerMenuPanel {
          id: powerMenu
          visible_name: "powermenu"
        }

        FilesTui {
          id: filesTui
          visible_name: "yazi"
        }

        BindsPanel {
          id: binds
          visible_name: "binds"
          customWidth: Theme.s(600)
        }

        AvController {
          id: avController
          controlSection: true
        }
      }

      CenterNotch {
        target: dockPill
        mirrored: true
      }

      Pill {
        id: dockPill
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        border.width: 0
        pinBottom: true

        property bool shown: false
        // Hidden: push the dock down, leaving 2px on screen to catch the cursor
        anchors.bottomMargin: shown ? 0 : 2 - height

        Behavior on anchors.bottomMargin {
          NumberAnimation { duration: 250; easing.type: Easing.OutCubic }
        }

        HoverHandler {
          parent: dockPill
          onHoveredChanged: {
            if (hovered && dock.groupList.length > 0) {
              hideDockTimer.stop()
              dockPill.shown = true
            } else {
              hideDockTimer.restart()
            }
          }
        }

        Timer {
          id: hideDockTimer
          interval: 300
          onTriggered: dockPill.shown = false
        }

        DockPanel {
          id: dock
          open: dockPill.shown
        }
      }

      HyprlandFocusGrab {
        id: grab
        active: topLevel.panelOpenHere
        windows: [ topLevel ]
        onCleared: Panel.activeSection = Panel.activeMode
      }
    }
  }
}
