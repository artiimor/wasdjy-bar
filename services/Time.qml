pragma Singleton

import Quickshell
import QtQuick

Singleton {
  property string time: Qt.formatDateTime(clock.date, "hh:mm")

  SystemClock {
    id: clock
  }
}
