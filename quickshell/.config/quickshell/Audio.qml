pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    readonly property bool muted: Pipewire.defaultAudioSink?.audio?.muted ?? false
    readonly property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    function changeVolume(amount) {
        const audio = Pipewire.defaultAudioSink?.audio;
        if (!audio)
            return;
        audio.volume = Math.max(0, Math.min(1, audio.volume + amount));
    }
    function toggleMute() {
        const audio = Pipewire.defaultAudioSink?.audio;
        if (!audio)
            return;
        audio.muted = !audio.muted;
    }
}
