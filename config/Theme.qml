pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property var ui: ({})
  property var allThemesDataJson: []

  readonly property string wallpaper: "file://" + Quickshell.env("HOME") + "/.config/themes/current/backgrounds/default.png"
 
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
    function reload(): void { themeFile.reload() }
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
  }
}
