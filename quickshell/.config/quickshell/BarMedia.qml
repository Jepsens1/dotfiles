import QtQuick

BarText {
    visible: Media.player !== null
    text: (Media.player?.trackArtist ?? "") + " - " + (Media.player?.trackTitle ?? "")
    color: Media.player?.isPlaying ? Theme.foreground : Theme.comment

    width: Math.min(implicitWidth, 300)
    elide: Text.ElideRight

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Media.player.togglePlaying()
    }
}
