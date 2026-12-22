pragma Singleton
import Quickshell
import Quickshell.Services.Mpris
import QtQuick

Singleton {
    property MprisPlayer player: Mpris.players.values.find(p => p.isPlaying)
    ?? Mpris.players.values[0] ?? null
}