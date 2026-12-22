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
    margins.top: 12
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: 400
    implicitHeight: 200

    Rectangle {
        anchors.fill: parent
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent

        BarText {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.margins: 16
            text: "Notifications"
        }
    }
}
