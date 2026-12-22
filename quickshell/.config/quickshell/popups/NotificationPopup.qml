import Quickshell
import QtQuick
import qs.services

PanelWindow {
    id: root
    visible: Notifications.popups.length > 0
    anchors.top: true
    anchors.right: true
    anchors.bottom: true
    margins.top: 12
    margins.right: 0
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: 372
    mask: Region {
        item: list
    }

    Column {
        id: list
        spacing: 8

        move: Transition {
            NumberAnimation {
                property: "y"
                duration: 250
                easing.type: Easing.OutCubic
            }
        }

        Repeater {
            model: ScriptModel {
                values: Notifications.popups
            }

            NotificationCard {}
        }
    }
}
