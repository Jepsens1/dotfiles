import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root

    function toggle() {
        root.visible = !root.visible;
    }

    visible: false
    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? null
    anchors.top: true
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    exclusiveZone: -1
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    IpcHandler {
        target: "launcher"

        function toggle(): void {
            root.toggle();
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }
    Rectangle {
        anchors.centerIn: parent
        width: 520
        height: 480
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()

        ListView {
            id: list
            anchors.fill: parent
            anchors.margins: 12
            clip: true
            model: DesktopEntries.applications

            delegate: Rectangle {
                id: row
                required property var modelData

                width: list.width
                height: 44
                radius: 8
                color: "transparent"

                IconImage {
                    id: icon
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    implicitSize: 26
                    source: Quickshell.iconPath(row.modelData.icon)
                }

                BarText {
                    anchors.left: icon.right
                    anchors.leftMargin: 12
                    anchors.verticalCenter: parent.verticalCenter
                    text: row.modelData.name
                }
            }
        }
    }
}
