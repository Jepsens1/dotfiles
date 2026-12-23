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
            command: ["uwsm", "app", "--", "hyprlock"]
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
        root.selected = 0;
        root.visible = !root.visible;
    }

    function run(index) {
        root.visible = false;
        Quickshell.execDetached(root.entries[index].command);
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
        width: row.width + 2 * Style.spaceLarge
        height: row.height + 2 * Style.spaceLarge
        radius: Style.radius
        color: Theme.background
        border.width: Style.border
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()
        Keys.onLeftPressed: root.selected = Math.max(root.selected - 1, 0)
        Keys.onRightPressed: root.selected = Math.min(root.selected + 1, 3)
        Keys.onReturnPressed: root.run(root.selected)

        Row {
            id: row
            anchors.centerIn: parent
            spacing: Style.spaceMedium

            Repeater {
                model: root.entries

                Rectangle {
                    id: button
                    required property var modelData
                    required property int index
                    readonly property bool active: index === root.selected

                    width: 110
                    height: 100
                    radius: Style.radius
                    color: active ? Theme.accent : "transparent"

                    Column {
                        anchors.centerIn: parent
                        spacing: Style.spaceSmall

                        BarText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: button.modelData.icon
                            font.family: Style.iconFont
                            font.pixelSize: Style.iconLarge
                            color: button.active ? Theme.background : Theme.foreground
                        }
                        BarText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: button.modelData.text
                            color: button.active ? Theme.background : Theme.foreground
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onEntered: root.selected = button.index
                        onClicked: root.run(button.index)
                    }
                }
            }
        }
    }
}
