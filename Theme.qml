pragma Singleton

import Quickshell
import QtQuick

QtObject {
  readonly property string currentTheme: "dracula"

  // Semantic colors — components use these names
  readonly property color bg:        themed.bg
  readonly property color bgAlt:     themed.bgAlt
  readonly property color fg:        themed.fg
  readonly property color fgAlt:     themed.fgAlt
  readonly property color accent:    themed.accent
  readonly property color surface:   themed.surface
  readonly property color error:     themed.error
  readonly property color warning:   themed.warning
  readonly property color success:   themed.success

  // Theme definitions
  readonly property var themes: ({
    "mocha": {
      bg: "#1e1e2e", bgAlt: "#181825",
      fg: "#cdd6f4", fgAlt: "#a6adc8",
      accent: "#89b4fa", surface: "#313244",
      error: "#f38ba8", warning: "#fab387", success: "#a6e3a1"
    },
    "latte": {
      bg: "#eff1f5", bgAlt: "#e6e9ef",
      fg: "#4c4f69", fgAlt: "#5c5f77",
      accent: "#1e66f5", surface: "#ccd0da",
      error: "#d20f39", warning: "#fe640b", success: "#40a02b"
    },
    "dracula": {
      bg: "#282a36", bgAlt: "#21222c",
      fg: "#f8f8f2", fgAlt: "#bd93f9",
      accent: "#bd93f9", surface: "#44475a",
      error: "#ff5555", warning: "#ffb86c", success: "#50fa7b"
    }
  })

  readonly property var themed: themes[currentTheme] || themes["mocha"]
}
