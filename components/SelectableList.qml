import Quickshell
import QtQuick
import QtQuick.Controls
import qs.config

ListView {
  id: root
  property int text1Width: 0
  property var textFor: function(item) { return item.name ?? "" }
  property var text2For: function(item) { return item.description ?? "" }
  property var iconFor: function(item) {
    if (item.icon == undefined) {
      return ""
    }
    return Quickshell.iconPath(item.icon)
  }
  signal activated(var item)
  signal dismissed()

  clip: true
  spacing: Theme.spaceMd
  currentIndex: 0
  highlightFollowsCurrentItem: true
  ScrollBar.vertical: ScrollBar {
    policy: ScrollBar.AsNeeded
  }

  Keys.onPressed: (event) => {
    if (event.key == Qt.Key_Up) {
      root.currentIndex = Math.max(0, root.currentIndex - 1)
      event.accepted = true;
    }
    if (event.key == Qt.Key_Down) {
      root.currentIndex = Math.min(root.count - 1, root.currentIndex + 1)
      event.accepted = true;
    }
    if (event.key == Qt.Key_Return || event.key == Qt.Key_Enter) {
      if (root.currentItem) root.activated(root.currentItem.modelData)
      event.accepted = true;
    }
    if (event.key == Qt.Key_Escape) {
      root.dismissed()
      event.accepted = true;
    }
  }

  delegate: SelectableRectangle {
    id: entry
    required property int index
    required property var modelData
    width: ListView.view.width
    imagePath: root.iconFor(modelData)
    text1: root.textFor(modelData)
    text2: root.text2For(modelData)
    text1Width: root.text1Width
    selected: ListView.isCurrentItem
    clickFunction: function() { root.activated(entry.modelData) }
    hoverFunction: function() { root.currentIndex = entry.index }
  }
}
