pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
  id: root

  readonly property string language: systemLocale().startsWith("es") ? "es" : "en"
  readonly property string localeName: language === "es" ? "es_ES" : "en_US"

  function tr(key) {
    return texts.strings[key] ?? key
  }

  function systemLocale() {
    return Quickshell.env("LC_ALL") || Quickshell.env("LC_MESSAGES") || Quickshell.env("LANG") || ""
  }

  FileView {
    id: texts
    property var strings: JSON.parse(text() || "{}")

    path: Quickshell.shellPath("translations/" + root.language + ".json")
    blockLoading: true
  }
}
