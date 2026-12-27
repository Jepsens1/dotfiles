import Quickshell.Hyprland
import QtQuick
import qs.services

Rectangle {
    id: root
    property date time
    property string screenName: ""
    property bool volumeShown: false
    property bool open: false
    readonly property real column: Math.min(width, details.width + 2 * margin)
    property real progress: open ? 1 : 0
    readonly property bool pinned: Notifications.panelOpen && Hyprland.focusedMonitor?.name === screenName
    readonly property bool active: hover.hovered || volumeSlider.dragging || pinned
    readonly property real margin: 1.5 * Style.spaceLarge
    property real openWidth: details.width + 2 * margin + (Notifications.count > 0 ? Style.cardWidth + margin : 0)
    readonly property real closedWidth: bell.width + clock.width + 2 * margin + Style.spaceMedium + (middle.visible ? middle.width + Style.spaceMedium : 0) - Style.barPadding
    readonly property bool playing: Media.player?.isPlaying ?? false

    width: closedWidth + Math.max(0, progress) * Math.max(0, openWidth - closedWidth)
    height: Style.barHeight + Math.max(0, progress) * (details.height + Style.spaceSmall + Style.spaceMedium + Style.spaceLarge)
    radius: Style.barHeight / 2
    color: Theme.background
    clip: true

    Behavior on progress {
        NumberAnimation {
            duration: Style.animation
            easing.type: Easing.OutBack
        }
    }

    Behavior on openWidth {
        NumberAnimation {
            duration: Style.animation
            easing.type: Easing.OutCubic
        }
    }

    HoverHandler {
        id: hover
    }

    onActiveChanged: {
        if (!active)
            open = false;
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.NoButton
        onWheel: wheel => Audio.changeVolume(wheel.angleDelta.y / 120 * 0.01)
    }

    Timer {
        interval: 150 // milliseconds
        running: root.active
        onTriggered: root.open = true
    }

    function showVolume() {
        if (root.open || Hyprland.focusedMonitor?.name !== root.screenName)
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

    Item {
        id: header
        y: Math.max(0, root.progress) * Style.spaceSmall
        x: (root.column - width) / 2
        width: Math.min(root.column, root.closedWidth)
        height: Style.barHeight

        BarNotifications {
            id: bell
            x: root.margin - Style.barPadding
        }

        Item {
            id: middle
            x: (bell.x + bell.width + clock.x - width) / 2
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
            id: clock
            anchors.right: parent.right
            anchors.rightMargin: root.margin
            anchors.verticalCenter: parent.verticalCenter
            text: root.time.toLocaleString(Style.locale, "ddd d · HH:mm")
            color: Theme.foreground
        }
    }

    Column {
        id: details
        anchors.top: header.bottom
        anchors.topMargin: Style.spaceMedium
        anchors.left: parent.left
        anchors.leftMargin: root.margin
        width: 334
        spacing: Style.spaceMedium
        opacity: root.open ? 1 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: Style.animation
            }
        }

        IslandMusic {
            active: root.open
            width: parent.width
        }

        IslandCalendar {
            active: root.open
            width: parent.width
            time: root.time
        }

        IslandVolume {
            id: volumeSlider
            width: parent.width
        }
    }
    IslandNotifications {
        anchors.top: header.top
        anchors.topMargin: Style.spaceTiny
        anchors.bottom: details.bottom
        anchors.left: details.right
        anchors.leftMargin: root.margin
        opacity: details.opacity
    }

    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        color: "transparent"
        border.width: root.progress > 0 ? Style.border : 0
        border.color: Theme.accent
    }
}
