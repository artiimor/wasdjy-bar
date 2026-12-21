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
import qs.services.launcher
import qs.widgets.music
import QtQuick.Controls
import Quickshell.Wayland

ShellRoot {
  id: root

  property string errorMessage: ""
  property int attempts: 0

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
        root.errorMessage = "Contraseña incorrecta"
      } else if (result == PamResult.MaxTries) {
        root.errorMessage = "Demasiados intentos"
      }
      start()
    }
    onError: {
      root.errorMessage = "Error de PAM"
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
      exclusiveZone: Theme.s(40)
      mask: Region {
        Region { item: workspacesPill }
        Region { item: centerPill }
      }

      Pill {
        id: workspacesPill
        anchors.top: parent.top
        anchors.topMargin: Theme.s(3)
        anchors.leftMargin: Theme.s(5)
        anchors.left: parent.left
        border.width: 1
        border.color: Theme.ui.accent ?? ""
        extraHeight: Theme.s(5)
        Workspaces {
        }
      }

      NotchShape {
        target: centerPill
      }

      Pill {
        id: centerPill
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        color: "transparent"
        border.width: 0

        Launcher {
          id: launcher
          visible_name: "launcher"
        }

        SpotatuiSection {
          visible_name: "music"
        }
    
        Music {
          id: music
          visible_name: "music"
        }

        Spotatui {
          id: spotatui
          visible_name: "spotatui"
        }

        SingleNotificationMessage {
          id: singleNotification
          visible_name: "singleNotification"
        }
    
        PowerSection {
          visible_name: "shell"
        }
        BrightSection {
          visible_name: "shell"
        }
        AudioSection {
          visible_name: "shell"
        }
        Clock {
          visible_name: "shell"
        }
        BluetoothSection {
          visible_name: "shell"
        }
        WifiSection {
          visible_name: "shell"
        }
        NotificationSection{
          visible_name: "shell"
        }
    
        AudioPanel {
          id: audio_panel
          visible_name: "audio"
        }
        // BluetoothPanel {
        //   id: bluetooth_panel
        //   visible_name: "bluetooth"
        // }
        ThemePanel {
          id: themePanel
          visible_name: "themes"
        }
        WifiPanel {
          id: wifi_panel
          visible_name: "wifi"
        }
        BrightPanel {
          id: bright_panel
          visible_name: "bright"
        }
        NotificationPanel{
          id: notification_panel
          visible_name: "notification"
        }
        PowerMenuPanel{
          id: powerMenu
          visible_name: "powermenu"
        }
    
        AvController {
          id: avController
          controlSection: true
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
