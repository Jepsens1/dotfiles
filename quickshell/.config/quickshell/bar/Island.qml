import QtQuick
import qs.services

Rectangle {
    id: root
    property date time

    width: header.width + 2 * Style.spaceLarge
    height: Style.barHeight
    radius: Style.barHeight / 2
    color: Theme.background
    clip: true

    Row {
        id: header
        anchors.horizontalCenter: parent.horizontalCenter
        height: Style.barHeight
        spacing: Style.spaceMedium

        BarNotifications {}

        BarText {
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(root.time, "HH:mm")
            color: Theme.accent
        }
    }
}
