import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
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
        target: "power"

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
        width: 400
        height: 130
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()

        BarText {
            anchors.centerIn: parent
            text: "Power menu"
        }
    }
}
