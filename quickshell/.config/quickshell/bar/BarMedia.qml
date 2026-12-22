import QtQuick
import qs.services

BarModule {
    visible: Media.player !== null
    readonly property string artist: Media.player?.trackArtist ?? ""
    readonly property string title: Media.player?.trackTitle ?? ""
    readonly property string icon: Media.player?.isPlaying ? "  " : "  "
    text: icon + (artist ? artist + " - " : "") + title
    moduleColor: Theme.purple
    maxTextWidth: 400
    onClicked: Media.player.togglePlaying()
}
