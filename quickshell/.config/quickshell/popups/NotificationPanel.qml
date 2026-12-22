import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    visible: Notifications.panelOpen
    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? null
    anchors.top: true
    anchors.bottom: true
    margins.top: 12
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: 392
    mask: Region {
        item: box
    }

    Rectangle {
        id: box
        width: parent.width
        height: title.height + scroll.height + 44
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent

        BarText {
            id: title
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.margins: 16
            text: "Notifications"
        }
        Flickable {
            id: scroll
            anchors.top: title.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.topMargin: 12
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            height: Math.min(list.height, 600)
            contentHeight: list.height
            clip: true

            Column {
                id: list
                spacing: 8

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
}
