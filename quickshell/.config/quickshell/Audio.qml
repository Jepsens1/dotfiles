pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    property bool muted: Pipewire.defaultAudioSink?.audio?.muted ?? false
    property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }
}