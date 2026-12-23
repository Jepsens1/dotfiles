import Quickshell
import QtQuick
import qs.services

PanelWindow {
    id: root
    visible: Notifications.popups.length > 0
    anchors.top: true
    anchors.right: true
    anchors.bottom: true
    margins.top: Style.spaceMedium
    margins.right: 0
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: Style.cardWidth + Style.spaceMedium
    mask: Region {
        item: list
    }

    Column {
        id: list
        spacing: Style.spaceSmall

        move: Transition {
            NumberAnimation {
                property: "y"
                duration: Style.animation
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
