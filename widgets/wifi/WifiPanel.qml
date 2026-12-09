import QtQuick
import QtQuick.Layouts
import qs.services
import qs.widgets
import qs.config
import QtQuick.Controls

PopUpPanel {
  visible_name: "wifi"
  implicitHeight: column.implicitHeight + 32

  ColumnLayout {
    id: column
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: 10
    anchors.topMargin: 16
    spacing: 8

    // TODO extract to a common component
    Switch {
      id: sw
      text: qsTr("On/Off")
      checked: Wifi.wifi_enabled
      onClicked: Wifi.onOffWifi()
      contentItem: Text {
        text: sw.text
        color: Theme.ui.fg
        leftPadding: sw.indicator.width + 8
        verticalAlignment: Text.AlignVCenter
      }

      indicator: Rectangle {
        implicitWidth: 38; implicitHeight: 22; radius: 11
        color: sw.checked ? Theme.ui.accent : Theme.ui.surface
        border.color: Theme.ui.border
        Behavior on color { ColorAnimation { duration: 120 } }
        Rectangle {
          width: 18; height: 18; radius: 9; y: 2
          x: sw.checked ? parent.width - width - 2 : 2
          color: Theme.ui.fg
          Behavior on x { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
        }
      }
    }


    // TODO extract
    Rectangle {
      Layout.fillWidth: true
      implicitHeight: row.implicitHeight + 21

      color: mouse.hovered? Theme.ui.surface : Theme.ui.launcherBg

      HoverHandler {
        id: mouse
        acceptedDevices: PointerDevice.mouse | PointerDevice.TouchPad
      }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Wifi.change_scanning_state();
      }

      RowLayout {
        id: row
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 8

        Text {
          text: row.getScannerText();
          color: Theme.ui.fg ?? ""
        }

        function getScannerText() {
          return Wifi.scannerEnabled? "Stop scanner" : "Start scanner";
        }
      }
    }

    Repeater {
      model: Wifi.wifi_device?.networks

      Rectangle {
        required property var modelData
        Layout.fillWidth: true
        implicitHeight: row.implicitHeight + 21

        color: mouse.hovered? Theme.ui.surface : Theme.ui.launcherBg

        HoverHandler {
          id: mouse
          acceptedDevices: PointerDevice.mouse | PointerDevice.TouchPad
        }

        MouseArea {
          anchors.fill: parent
          cursorShape: Qt.PointingHandCursor
          onClicked: Wifi.connectToNetwork(modelData, "");
        }

        RowLayout {
          id: row
          anchors.fill: parent
          anchors.leftMargin: 10
          anchors.rightMargin: 10
          spacing: 8

          Text {
            visible: modelData.connected
            Layout.fillWidth: true
            text: "\uf0c1"
            color: Theme.ui.fg
          }

          Text {
            Layout.fillWidth: true
            text: modelData.name
            color: Theme.ui.fg
          }

          Text {
            Layout.fillWidth: true
            text: Wifi.getNetworkSecurityType(modelData);
            color: Theme.ui.fg
          }

        }
      }
    }
  }
}

