import Quickshell.Io
import QtQuick
import qs.services

Column {
    id: root
    property bool active: false
    property real position: 0
    spacing: Style.spaceMedium
    visible: Media.player !== null

    function jump(x) {
        const player = Media.player;
        if (!player?.canSeek)
            return;
        root.position = x / line.width * player.length;
        player.position = root.position;
    }

    function clock(seconds) {
        const h = Math.floor(seconds / 3600);
        const m = Math.floor(seconds / 60) % 60;
        const s = Math.floor(seconds) % 60;
        const two = n => String(n).padStart(2, "0");
        return h > 0 ? `${h}:${two(m)}:${two(s)}` : `${m}:${two(s)}`;
    }

    Process {
        id: ask
        command: ["busctl", "--user", "get-property", Media.player?.dbusName ?? "", "/org/mpris/MediaPlayer2", "org.mpris.MediaPlayer2.Player", "Position"]
        stdout: StdioCollector {
            onStreamFinished: root.position = (Number(text.split(" ")[1]) || 0) / 1000000
        }
    }

    Timer {
        interval: 1000 // milliseconds
        running: root.active && Media.player !== null
        repeat: true
        triggeredOnStart: true
        onTriggered: ask.running = true
    }

    Row {
        spacing: Style.spaceMedium

        Image {
            width: 96
            height: 96
            source: Media.player?.trackArtUrl ?? ""
            sourceSize.width: 192
            fillMode: Image.PreserveAspectCrop
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            width: root.width - 96 - Style.spaceMedium
            spacing: Style.spaceTiny

            BarText {
                width: parent.width
                elide: Text.ElideRight
                text: Media.player?.trackTitle ?? ""
            }

            BarText {
                width: parent.width
                elide: Text.ElideRight
                text: Media.player?.trackArtist ?? ""
                font.pixelSize: Style.textSmall
                color: Theme.comment
            }

            Row {
                spacing: Style.spaceLarge

                IslandButton {
                    text: "󰒮"
                    onClicked: Media.player.previous()
                }
                IslandButton {
                    text: Media.player?.isPlaying ? "󰏤" : "󰐊"
                    onClicked: Media.player.togglePlaying()
                }
                IslandButton {
                    text: "󰒭"
                    onClicked: Media.player.next()
                }
            }
        }
    }

    Item {
        width: parent.width
        height: 20
        visible: (Media.player?.length ?? 0) > 0

        BarText {
            id: elapsed
            anchors.verticalCenter: parent.verticalCenter
            text: root.clock(root.position)
            font.pixelSize: Style.textSmall
            color: Theme.comment
        }

        BarText {
            id: total
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: root.clock(Media.player?.length ?? 0)
            font.pixelSize: Style.textSmall
            color: Theme.comment
        }
        Rectangle {
            id: line
            anchors.left: elapsed.right
            anchors.right: total.left
            anchors.margins: Style.spaceSmall
            anchors.verticalCenter: parent.verticalCenter
            height: Style.spaceSmall
            radius: height / 2
            color: Theme.gutter

            Rectangle {
                width: parent.width * Math.min(1, root.position / (Media.player?.length ?? 1))
                height: parent.height
                radius: height / 2
                color: Theme.purple
            }
            MouseArea {
                anchors.fill: parent
                anchors.topMargin: -Style.spaceSmall
                anchors.bottomMargin: -Style.spaceSmall
                cursorShape: Qt.PointingHandCursor
                onClicked: mouse => root.jump(mouse.x)
            }
        }
    }
}
