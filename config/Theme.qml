pragma Singleton

import Quickshell
import Quickshell.Io
import qs.services

Singleton {
  id: root
  property var ui: ({})

  // Global UI scale: 1.0 = original size. Change this to resize everything.
  readonly property real scale: 1.1
  readonly property real fontSize: Qt.application.font.pointSize * scale
  function s(v) { return Math.round(v * scale) }

  // Spacing scale (margins, padding, spacing). Use these instead of raw numbers.
  readonly property int spaceXs: s(2)   // fine tuning, gap between buttons
  readonly property int spaceSm: s(4)   // small
  readonly property int spaceMd: s(8)   // medium
  readonly property int spaceLg: s(12)  // large
  readonly property int spaceXl: s(16)  // extra large

  readonly property string textFont: "GeistMono Nerd Font"
  readonly property string iconFont: "JetBrainsMono Nerd Font"
  property var allThemesDataJson: []
  property string currentTheme: ""  // folder name of the active theme

  property string wallpaper: "file://" + Quickshell.env("HOME") + "/.config/themes/current/backgrounds/default.jpg"

  Process {
    id: wallpaperProc
    command: ["wasdjy-background", "--path"]
    running: true

    stdout: SplitParser {
      onRead: data => {
        if (data.trim() !== "") root.wallpaper = "file://" + data.trim();
      }
    }
  }
 
  Process {
    id: currentThemeProc
    command: ["readlink", Quickshell.env("HOME") + "/.config/themes/current"]
    running: true

    stdout: SplitParser {
      onRead: data => {
        if (data.trim() !== "") root.currentTheme = data.trim().split("/").pop();
      }
    }
  }

  FileView {
    id: themeFile
    path: Quickshell.env("HOME") + "/.config/themes/current/theme.json"
    blockLoading: true
    onLoaded: {
      try {
        const t = JSON.parse(text());
        root.ui = t.ui ?? {};
      } catch (e) {
        console.warn("Theme: theme.json no válido:", e);
      }
    }
  }

  IpcHandler {
    target: "bartheme"
    function reload(): void {
      themeFile.reload();
      ConfigFile.reload();
      wallpaperProc.running = true;
      currentThemeProc.running = true;
    }
  }

  Process {
    id: themeList
    command: ["wasdjy-theme", "--list"]
    running: true

    stdout: SplitParser {
      onRead: data => root.allThemesDataJson = root.allThemesDataJson.concat([data])
    }
  }

  function changeTheme(themeName) {
    Quickshell.execDetached(["wasdjy-theme", themeName])
    currentTheme = themeName
  }
}
