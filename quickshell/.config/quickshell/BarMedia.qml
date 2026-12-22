import QtQuick

BarModule {
    visible: Media.player !== null
    property string artist: Media.player?.trackArtist ?? ""
    property string title: Media.player?.trackTitle ?? ""
    property string icon: Media.player?.isPlaying ? "  " : "  "
    text: icon + (artist ? artist + " - " : "") + title
    moduleColor: Theme.purple
    maxTextWidth: 400
    onClicked: Media.player.togglePlaying()
}
