import Quickshell.Hyprland
import QtQuick
import qs.services

Rectangle {
    id: root
    property date time
    property string screenName: ""
    property bool volumeShown: false
    readonly property bool playing: Media.player?.isPlaying ?? false

    width: header.width + 3 * Style.spaceLarge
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
        spacing: Style.spaceLarge

        BarNotifications {}

        Item {
            id: middle
            width: root.volumeShown ? 150 : root.playing ? 110 : 0
            height: parent.height
            visible: width > 0
            clip: true

            Behavior on width {
                NumberAnimation {
                    duration: Style.animation
                    easing.type: Easing.OutCubic
                }
            }

            Item {
                anchors.fill: parent
                visible: root.volumeShown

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

            Row {
                anchors.centerIn: parent
                height: 22
                spacing: 3
                visible: !root.volumeShown

                Repeater {
                    model: 16

                    Rectangle {
                        required property int index
                        anchors.bottom: parent.bottom
                        width: 4
                        height: Math.max(width, parent.height * (Visualizer.bars[index] ?? 0))
                        radius: width / 2
                        gradient: Gradient {
                            GradientStop {
                                position: 0
                                color: Theme.accent
                            }
                            GradientStop {
                                position: 1
                                color: Theme.purple
                            }
                        }
                    }
                }
            }
        }

        BarText {
            anchors.verticalCenter: parent.verticalCenter
            text: Qt.formatDateTime(root.time, "ddd d · HH:mm")
            color: Theme.foreground
        }
    }
}
