import Quickshell
import QtQuick

PanelWindow {
    id: root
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
        target: Audio

        function onVolumeChanged() {
            root.showPopup();
        }
        function onMutedChanged() {
            root.showPopup();
        }
    }
    Rectangle {
        color: Theme.background
        anchors.fill: parent
        radius: 5
        Text {
            text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
            color: Theme.foreground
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
            color: Theme.gutter
            anchors.right: parent.right
            anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            Rectangle {
                height: parent.height
                radius: 4
                color: Audio.muted ? Theme.comment : Theme.accent
                width: parent.width * Audio.volume
                Behavior on width {
                    NumberAnimation {
                        duration: 150
                    }
                }
            }
        }
    }
}