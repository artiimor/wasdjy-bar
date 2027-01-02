import Quickshell
import QtQuick
import QtQml.Models
import Quickshell.Services.SystemTray
import qs.components
import qs.services
import qs.config

PopUpPanel {
  id: root

  // Opened submenus, from the outermost to the innermost
  property var path: []
  readonly property var item: Panel.trayItem
  readonly property int maxListHeight: Theme.s(420)

  readonly property string heading: path.length > 0
    ? path[path.length - 1].text
    : item?.title || item?.tooltipTitle || appName(item?.id ?? "")

  // lazy fix lmao fvck discord
  function appName(id) {
    const name = id.replace(/[_-]status[_-]icon.*$/, "")
    return name.charAt(0).toUpperCase() + name.slice(1)
  }

  implicitHeight: header.height + list.height + 3 * Theme.spaceLg

  Connections {
    target: Panel
    function onTrayItemChanged() { root.path = [] }
  }

  onVisibleChanged: if (!visible) path = []

  // Close if the app leaves the tray while its menu is open
  Connections {
    target: SystemTray.items
    function onValuesChanged() {
      if (Panel.activeSection === root.visible_name && !SystemTray.items.values.includes(root.item))
        Panel.activeSection = Panel.activeMode
    }
  }

  // One opener per level: a submenu entry only lives while its parent stays open
  Instantiator {
    id: openers
    model: root.visible ? root.path.length + 1 : 0
    delegate: QsMenuOpener {
      required property int index
      menu: index === 0 ? root.item?.menu ?? null : root.path[index - 1]
    }
    onObjectAdded: root.current = objectAt(count - 1)
    onObjectRemoved: root.current = objectAt(count - 1)
  }
  property var current: null

  PanelHeader {
    id: header
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: Theme.spaceLg
    title: root.heading
    actionIcon: root.path.length > 0 ? "\uf060" : ""
    actionFunction: () => root.path = root.path.slice(0, -1)
  }

  Flickable {
    id: list
    anchors.top: header.bottom
    anchors.topMargin: Theme.spaceLg
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.leftMargin: Theme.spaceMd
    anchors.rightMargin: Theme.spaceMd
    height: Math.min(column.implicitHeight, root.maxListHeight)
    contentHeight: column.implicitHeight
    boundsBehavior: Flickable.StopAtBounds
    clip: true

    Column {
      id: column
      width: list.width
      spacing: Theme.spaceXs

      Repeater {
        model: root.current?.children ?? null

        delegate: Item {
          id: entry
          required property var modelData
          width: column.width
          implicitHeight: modelData.isSeparator ? Theme.spaceMd + 1 : row.implicitHeight

          Rectangle {
            visible: entry.modelData.isSeparator
            anchors.centerIn: parent
            width: parent.width - 2 * Theme.spaceLg
            height: 1
            color: Theme.ui.border ?? ""
            opacity: 0.5
          }

          ListRow {
            id: row
            visible: !entry.modelData.isSeparator
            enabled: entry.modelData.enabled
            width: parent.width
            labelOpacity: entry.modelData.enabled ? 1 : 0.4
            imagePath: entry.modelData.icon
            label: entry.modelData.text
            icon: {
              const checked = entry.modelData.checkState === Qt.Checked
              if (entry.modelData.buttonType === QsMenuButtonType.CheckBox)
                return checked ? "\uf14a" : "\uf096"
              if (entry.modelData.buttonType === QsMenuButtonType.RadioButton)
                return checked ? "\uf192" : "\uf10c"
              return ""
            }
            trailingIcon: entry.modelData.hasChildren ? "\uf054" : ""
            clickFunction: () => {
              if (entry.modelData.hasChildren) {
                root.path = root.path.concat([entry.modelData])
              } else {
                entry.modelData.triggered()
                Panel.activeSection = Panel.activeMode
              }
            }
          }
        }
      }
    }
  }
}
