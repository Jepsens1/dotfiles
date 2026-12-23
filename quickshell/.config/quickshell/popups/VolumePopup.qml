import Quickshell
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    visible: false
    implicitWidth: 320
    implicitHeight: 64
    exclusiveZone: 0
    color: "transparent"
    mask: Region {}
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
        radius: Style.radius
        BarText {
            text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
            anchors.left: parent.left
            anchors.leftMargin: Style.spaceLarge
            anchors.verticalCenter: parent.verticalCenter
        }
        Rectangle {
            id: track
            width: 210
            height: 8
            radius: height / 2
            color: Theme.gutter
            anchors.right: parent.right
            anchors.rightMargin: Style.spaceLarge
            anchors.verticalCenter: parent.verticalCenter
            Rectangle {
                height: parent.height
                radius: height / 2
                color: Audio.muted ? Theme.comment : Theme.accent
                width: parent.width * Math.min(1, Audio.volume)
                Behavior on width {
                    NumberAnimation {
                        duration: Style.animation
                    }
                }
            }
        }
    }
}
