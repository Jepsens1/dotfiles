import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    property int theme: 0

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
        target: "themes"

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
        width: 872
        height: column.height + 32
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()

        Column {
            id: column
            anchors.centerIn: parent
            spacing: 16

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 12

                Repeater {
                    model: Themes.list

                    Rectangle {
                        id: tab
                        required property var modelData
                        required property int index
                        readonly property bool active: index === root.theme

                        width: label.width + 32
                        height: 36
                        radius: height / 2
                        color: active ? Theme.accent : "transparent"

                        BarText {
                            id: label
                            anchors.centerIn: parent
                            text: tab.modelData.name
                            color: tab.active ? Theme.background : Theme.foreground
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.theme = tab.index
                        }
                    }
                }
            }
        }
    }
}
