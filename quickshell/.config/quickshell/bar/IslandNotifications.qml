import Quickshell
import QtQuick
import qs.popups
import qs.services

Item {
    id: root
    width: Style.cardWidth
    visible: Notifications.count > 0

    // Keeps the wheel from changing the volume behind the list
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        onWheel: wheel => wheel.accepted = true
    }
    BarText {
        id: title
        text: "Notifications"
    }

    BarText {
        anchors.right: parent.right
        text: "Clear all"
        color: Theme.accent

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: Notifications.clearAll()
        }
    }

    Flickable {
        anchors.top: title.bottom
        anchors.topMargin: Style.spaceMedium
        anchors.bottom: parent.bottom
        width: parent.width
        contentHeight: list.height
        clip: true

        Column {
            id: list
            spacing: Style.spaceSmall

            Repeater {
                model: ScriptModel {
                    values: [...Notifications.all].reverse()
                }

                NotificationCard {
                    inPanel: true
                }
            }
        }
    }
}
