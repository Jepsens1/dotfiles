import Quickshell
import QtQuick
import qs.services

PanelWindow {
    id: root
    visible: Notifications.popups.length > 0
    anchors.top: true
    anchors.right: true
    margins.top: 12
    margins.right: 12
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: 360
    implicitHeight: list.implicitHeight

    Column {
        id: list
        spacing: 8

        Repeater {
            model: ScriptModel {
                values: Notifications.popups
            }

            NotificationCard {}
        }
    }
}
