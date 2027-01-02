// Lo que se ve en cada pantalla al bloquear: fondo, hora, fecha, usuario,
// campo de contraseña (puntos) y batería. La lógica de PAM vive en shell.qml.
import QtQuick
import QtQuick.Effects
import Quickshell
import qs.config
import qs.services

Item {
  id: root
  anchors.fill: parent

  property string error: ""
  property int attempts: 0

  signal submitted(string password)
  signal edited()

  readonly property string fontFamily: Theme.textFont
  readonly property color cFg: Theme.ui.fg ?? "#bebebe"
  readonly property color cMuted: Theme.ui.muted ?? "#8a8a8d"
  readonly property color cAccent: Theme.ui.accent ?? "#e68e0d"
  readonly property color cAccentDim: Theme.ui.accentDim ?? "#4a300a"
  readonly property color cRed: Theme.ui.red ?? "#d35f5f"
  readonly property color cBg: Theme.ui.bg ?? "#121212"
  readonly property int fieldRadius: Panel.globalRadius
  readonly property bool failed: error !== ""

  Image {
    id: wallpaper
    anchors.fill: parent
    source: Theme.wallpaper
    fillMode: Image.PreserveAspectCrop
    asynchronous: true
    visible: false
  }
  MultiEffect {
    anchors.fill: parent
    source: wallpaper
    brightness: -0.15
  }

  // shadow of hour
  Component {
    id: shadow
    MultiEffect {
      shadowEnabled: true
      shadowBlur: 0.6
      shadowOpacity: 0.6
    }
  }

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  // Hour
  Text {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: -180
    text: Qt.formatTime(clock.date, "HH:mm")
    color: root.cAccent
    font.family: root.fontFamily
    font.pixelSize: Theme.s(110)
    font.bold: true
    layer.enabled: true
    layer.effect: shadow
  }

  // Date
  Text {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: -105
    text: clock.date.toLocaleDateString(Qt.locale(I18n.localeName), I18n.tr("lock.dateFormat"))
    color: root.cMuted
    font.family: root.fontFamily
    font.pixelSize: Theme.s(20)
  }

  // User
  Row {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: -15
    spacing: Theme.spaceMd

    Text {
      text: "󰀄"
      color: root.cFg
      font.family: Theme.iconFont
      font.pixelSize: Theme.s(16)
    }
    Text {
      text: Quickshell.env("USER")
      color: root.cFg
      font.family: Theme.textFont
      font.pixelSize: Theme.s(16)
      font.bold: true
    }
  }

  // Password
  Rectangle {
    id: field
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.verticalCenter: parent.verticalCenter
    anchors.verticalCenterOffset: 40
    width: Theme.s(300)
    height: Theme.s(50)
    radius: root.fieldRadius

    gradient: Gradient {
      orientation: Gradient.Horizontal
      GradientStop { position: 0; color: root.failed ? root.cRed : root.cAccentDim }
      GradientStop { position: 1; color: root.failed ? root.cRed : root.cAccent }
    }

    SequentialAnimation {
      id: shake
      running: false
      loops: 2
      NumberAnimation { target: field; property: "anchors.horizontalCenterOffset"; to: 10; duration: 40 }
      NumberAnimation { target: field; property: "anchors.horizontalCenterOffset"; to: -10; duration: 80 }
      NumberAnimation { target: field; property: "anchors.horizontalCenterOffset"; to: 0; duration: 40 }
    }

    Rectangle {
      anchors.fill: parent
      anchors.margins: Theme.spaceXs
      radius: Math.max(0, root.fieldRadius - 2)
      color: root.cBg

      Row {
        anchors.centerIn: parent
        spacing: Theme.spaceMd
        Repeater {
          model: input.text.length
          Rectangle {
            width: Theme.s(10)
            height: Theme.s(10)
            radius: Theme.s(5)
            color: root.cFg
          }
        }
      }

      Text {
        anchors.centerIn: parent
        visible: input.text === ""
        text: root.failed ? (root.attempts > 0 ? root.error + " (" + root.attempts + ")" : root.error)
                          : I18n.tr("lock.password")
        color: root.failed ? root.cRed : root.cMuted
        font.family: root.fontFamily
        font.pixelSize: Theme.s(14)
        font.italic: root.failed
      }
    }

    TextInput {
      font.pointSize: Theme.fontSize
      font.family: Theme.textFont
      id: input
      anchors.fill: parent
      opacity: 0
      focus: true
      echoMode: TextInput.Password
      onTextChanged: if (text !== "") root.edited()
      onAccepted: {
        root.submitted(text)
        text = ""
      }
      Keys.onPressed: e => {
        if (e.key === Qt.Key_Escape) {
          text = ""
          e.accepted = true
        }
      }
      Component.onCompleted: forceActiveFocus()
    }
  }

  onAttemptsChanged: if (attempts > 0) shake.start()
}
