import Quickshell
import QtQuick
import qs.services

Item {
    id: root
    readonly property alias dragging: area.pressed
    height: 24

    function setVolume(x) {
        Audio.changeVolume(x / track.width - Audio.volume);
    }

    BarText {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onClicked: mouse => {
                if (mouse.button === Qt.RightButton)
                    Quickshell.execDetached(["uwsm", "app", "--", "pavucontrol"]);
                else
                    Audio.toggleMute();
            }
        }
    }

    Rectangle {
        id: track
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: 260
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

    MouseArea {
        id: area
        anchors.left: track.left
        anchors.right: track.right
        height: parent.height
        cursorShape: Qt.PointingHandCursor
        onPressed: mouse => root.setVolume(mouse.x)
        onPositionChanged: mouse => root.setVolume(mouse.x)
    }
}
