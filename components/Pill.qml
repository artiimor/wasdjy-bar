import QtQuick
import qs.config

Rectangle {
    default property alias content: holder.data

    color: Theme.ui.bg
    implicitWidth: holder.implicitWidth + 20
    implicitHeight: holder.implicitHeight + 10
    radius: height / 2

    Item {
        id: holder
        anchors.centerIn: parent
        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
    }
}
