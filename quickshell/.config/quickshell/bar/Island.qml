import Quickshell.Hyprland
import QtQuick
import qs.services

Rectangle {
    id: root
    property date time
    property string screenName: ""
    property bool volumeShown: false

    width: header.width + 2 * Style.spaceLarge
    height: Style.barHeight
    radius: Style.barHeight / 2
    color: Theme.background
    clip: true

    function showVolume() {
        if (Hyprland.focusedMonitor?.name !== root.screenName)
            return;
        root.volumeShown = true;
        volumeTimer.restart();
    }

    Timer {
        id: volumeTimer
        interval: 1500 // milliseconds
        onTriggered: root.volumeShown = false
    }

    Connections {
        target: Audio

        function onVolumeChanged() {
            root.showVolume();
        }

        function onMutedChanged() {
            root.showVolume();
        }
    }

    Row {
        id: header
        anchors.horizontalCenter: parent.horizontalCenter
        height: Style.barHeight
        spacing: Style.spaceMedium

        BarNotifications {}

        Item {
            id: middle
            width: root.volumeShown ? 150 : 0
            height: parent.height
            visible: width > 0
            clip: true

            Behavior on width {
                NumberAnimation {
                    duration: Style.animation
                    easing.type: Easing.OutCubic
                }
            }

            BarText {
                id: percent
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
            }

            Rectangle {
                anchors.left: percent.right
                anchors.leftMargin: Style.spaceSmall
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                height: Style.spaceSmall
                radius: height / 2
                color: Theme.gutter

                Rectangle {
                    width: parent.width * Math.min(1, Audio.volume)
                    height: parent.height
                    radius: height / 2
                    color: Audio.muted ? Theme.comment : Theme.accent
                }
            }
        }

        BarText {
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(root.time, "HH:mm")
            color: Theme.accent
        }
    }
}
