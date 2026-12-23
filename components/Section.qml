import QtQuick;
import Quickshell
import qs.services

Item {
  property var visible_name: ""
  property var controlSection: false

  visible: getVisibility()

  function getVisibility() {
    const section = Panel.centerSectionFor(QsWindow.window?.screen?.name);
    if (controlSection) {
      return Panel.idleModes.includes(section) && !Panel.nonSelectableIdleModes.includes(section);
    }
    return section === visible_name;
  }
}
