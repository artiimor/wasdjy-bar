import Quickshell
import QtQuick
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
import QtQuick.Controls
import Quickshell.Wayland

ShellRoot {
  id: root

  property string errorMessage: ""

  Wallpaper {}

  PamContext {
    id: pamContext
    onCompleted: function(result) {
      if (result == PamResult.Success) {
        root.errorMessage = ""
        PowerMenu.locked = false
        lock.locked = false
        return;
      }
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
      function submitPassword() {
        if (pamContext.responseRequired) {
          pamContext.respond(passwordField.text)
          passwordField.text = ""
        }
      }

      Column {
        anchors.centerIn: parent
        spacing: 10

        Row {
          Button {
            text: "unlock me"
            onClicked: function() {
              submitPassword()
            }
          }

          TextField {
            id: passwordField
            placeholderText: qsTr("Enter password")
            implicitWidth: 400
            echoMode: TextInput.Password
            onAccepted: {
              submitPassword()
            }
          }
        }

        Text {
          text: root.errorMessage
          color: "red"
          visible: text !== ""
        }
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
      margins.top: 10
      exclusiveZone: 30
      mask: Region {
        Region { item: workspacesPill }
        Region { item: centerPill }
      }

      Pill {
        id: workspacesPill
        anchors.top: parent.top
        anchors.leftMargin: 5
        anchors.left: parent.left
        Workspaces {}
      }
    
      Pill {
        id: centerPill
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 1
        border.color: Theme.ui.accent ?? ""
    
    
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
        BluetoothPanel {
          id: bluetooth_panel
          visible_name: "bluetooth"
        }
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
