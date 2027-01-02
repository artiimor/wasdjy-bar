pragma Singleton

import Quickshell
import QtQuick
import Quickshell.Io

Singleton {
  property string path: Quickshell.env("HOME") + "/.config/hypr/binds.txt"
  property var binds: null;

  FileView {
    id: bindsFile
    path: Quickshell.env("HOME") + "/.config/hypr/binds.txt"
    watchChanges: true
    onFileChanged: reload()
    onLoaded: {
      binds = parseBinds(text())
    }
  }

  function prettyKeys(keys) {
    return keys
      .replace("mouse:272", I18n.tr("binds.leftClick"))
      .replace("mouse:273", I18n.tr("binds.rightClick"))
      .replace("mouse_up", I18n.tr("binds.scrollUp"))
      .replace("mouse_down", I18n.tr("binds.scrollDown"))
      .replace("{n}", "1-0")
  }

  function parseBinds(text) {
    const binds = text.split("\n")
      .filter(l => l.trim() && !l.trim().startsWith("#"))
      .map(l => l.split("|").map(c => c.trim()))
      .filter(c => c.length >= 5 && c[2])
      .map(c => ({ id: c[0], name: prettyKeys(c[1]), description: c[2] }));
    return binds
  }
}
