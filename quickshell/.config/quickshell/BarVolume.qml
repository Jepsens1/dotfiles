import Quickshell
import QtQuick

Text {
    text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
    color: Theme.foreground

    MouseArea {
        anchors.fill: parent
        onClicked: Quickshell.execDetached(["pavucontrol"])
        cursorShape: Qt.PointingHandCursor
    }
}