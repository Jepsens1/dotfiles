import Quickshell
import QtQuick

Text {
    text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
    color: Theme.foreground

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: mouse => {
            if (mouse.button === Qt.RightButton)
                Audio.toggleMute();
            else
                Quickshell.execDetached(["pavucontrol"])
        }
        onWheel: wheel => Audio.changeVolume(wheel.angleDelta.y / 120 * 0.01)
    }
}