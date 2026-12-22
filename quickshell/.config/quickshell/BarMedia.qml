import QtQuick

BarModule {
    visible: Media.player !== null
    property string icon: Media.player?.isPlaying ? "  " : "  "
    text: icon + (Media.player?.trackArtist ?? "") + " - " + (Media.player?.trackTitle ?? "")
    moduleColor: Theme.purple
    maxTextWidth: 400
    onClicked: Media.player.togglePlaying()
}
