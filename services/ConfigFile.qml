pragma Singleton

import Quickshell
import Quickshell.Io
import qs.config

Singleton {
  function load() {}
  function reload() { configJsonFile.reload() }

  FileView {
    id: configJsonFile
    path: Quickshell.env("HOME") + "/.config/themes/current/quickshell_config.json"
    watchChanges: true
    onFileChanged: reload()
    onLoaded: {
      const radius = parseInt(parseJSON(text())?.borderRadius, 10)
      if (!isNaN(radius))
        Panel.globalRadius = radius
      else
        console.warn("borderRadius missing or invalid in global config file")
    }
  }

  function parseJSON(text) {
    try {
      return JSON.parse(text)
    } catch (e) {
      console.warn("JSON parse error:", e)
      return ({})
    }
  }
}
