import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    visible: Notifications.panelOpen
    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? null
    anchors.top: true
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    margins.top: Style.spaceMedium
    exclusiveZone: 0
    color: "transparent"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    MouseArea {
        anchors.fill: parent
        onClicked: Notifications.togglePanel()
    }

    Rectangle {
        id: box
        anchors.horizontalCenter: parent.horizontalCenter
        width: Style.cardWidth + 2 * Style.spaceLarge
        height: title.height + scroll.height + 2 * Style.spaceLarge + Style.spaceMedium
        radius: Style.radius
        color: Theme.background
        focus: true
        Keys.onEscapePressed: Notifications.togglePanel()
        border.width: Style.border
        border.color: Theme.accent

        MouseArea {
            anchors.fill: parent
        }

        BarText {
            id: title
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.margins: Style.spaceLarge
            text: Notifications.count > 0 ? "Notifications" : "Empty"
        }

        BarText {
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: Style.spaceLarge
            text: "Clear all"
            color: Theme.accent
            visible: Notifications.count > 0

            MouseArea {
                anchors.fill: parent
                onClicked: Notifications.clearAll()
            }
        }
        Flickable {
            id: scroll
            anchors.top: title.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.topMargin: Style.spaceMedium
            anchors.leftMargin: Style.spaceLarge
            anchors.rightMargin: Style.spaceLarge
            height: Math.min(list.height, 600)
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
}
