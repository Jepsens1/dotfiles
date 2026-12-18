import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

PanelWindow {
    id: root
    property bool muted: Pipewire.defaultAudioSink?.audio?.muted ?? false
    property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0
    visible: false
    implicitWidth: 320
    implicitHeight: 64
    exclusiveZone: 0
    color: "transparent"
    anchors.bottom: true
    margins.bottom: 80

    Timer {
        id: hideTimer
        interval: 1500 // milliseconds
        onTriggered: {
            root.visible = false;
        }
    }

    function showPopup() {
        root.visible = true;
        hideTimer.restart();
    }
    Connections {
        target: Pipewire.defaultAudioSink?.audio ?? null

        function onVolumeChanged() {
            root.showPopup();
        }
        function onMutedChanged() {
            root.showPopup();
        }
    }
    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }
    Rectangle {
        color: "black"
        anchors.fill: parent
        radius: 5
        Text {
            text: root.muted ? "Muted" : Math.round(root.volume * 100) + "%"
            color: "white"
            anchors.left: parent.left
            anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 17
        }
        Rectangle {
            id: track
            width: 210
            height: 8
            radius: 4
            color: "#444444"
            anchors.right: parent.right
            anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            Rectangle {
                height: parent.height
                radius: 4
                color: root.muted ? "gray" : "steelblue"
                width: parent.width * root.volume
                Behavior on width {
                    NumberAnimation {
                        duration: 150
                    }
                }
            }
        }
    }
}
