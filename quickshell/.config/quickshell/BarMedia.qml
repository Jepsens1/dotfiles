import QtQuick

BarModule {
    visible: Media.player !== null
    property string icon: Media.player?.isPlaying ? "  " : "  "
    text: icon + (Media.player?.trackArtist ?? "") + " - " + (Media.player?.trackTitle ?? "")
    moduleColor: Media.player?.isPlaying ? Theme.purple : Theme.comment
    maxTextWidth: 300
    onClicked: Media.player.togglePlaying()
}
