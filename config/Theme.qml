pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property var ui: ({})

  // Global UI scale: 1.0 = original size. Change this to resize everything.
  readonly property real scale: 1.1
  readonly property real fontSize: Qt.application.font.pointSize * scale
  function s(v) { return Math.round(v * scale) }

  readonly property string textFont: "Monaco"
  readonly property string iconFont: "JetBrainsMono Nerd Font"
  property var allThemesDataJson: []
  property var currentTheme: "matte-black" // TODO fix initial value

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
      wallpaperProc.running = true;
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
