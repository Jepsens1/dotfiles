import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    property int selected: 0
    readonly property var entries: [
        {
            icon: "󰌾",
            text: "Lock",
            command: ["hyprlock"]
        },
        {
            icon: "󰍃",
            text: "Logout",
            command: ["uwsm", "stop"]
        },
        {
            icon: "󰜉",
            text: "Reboot",
            command: ["systemctl", "reboot"]
        },
        {
            icon: "󰐥",
            text: "Shutdown",
            command: ["systemctl", "poweroff"]
        }
    ]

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
        width: row.width + 32
        height: row.height + 32
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()

        Row {
            id: row
            anchors.centerIn: parent
            spacing: 12

            Repeater {
                model: root.entries

                Rectangle {
                    id: button
                    required property var modelData
                    required property int index
                    readonly property bool active: index === root.selected

                    width: 110
                    height: 100
                    radius: 12
                    color: active ? Theme.accent : "transparent"

                    Column {
                        anchors.centerIn: parent
                        spacing: 6

                        BarText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: button.modelData.icon
                            font.pixelSize: 36
                            color: button.active ? Theme.background : Theme.foreground
                        }
                        BarText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: button.modelData.text
                            color: button.active ? Theme.background : Theme.foreground
                        }
                    }
                }
            }
        }
    }
}
