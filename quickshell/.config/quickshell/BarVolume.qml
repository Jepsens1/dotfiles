import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Text {
    id: root
    property bool muted: Pipewire.defaultAudioSink?.audio?.muted ?? false
    property real volume: Pipewire.defaultAudioSink?.audio?.volume ?? 0

    text: root.muted ? "Muted" : Math.round(root.volume * 100) + "%"
    color: Theme.foreground

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    MouseArea {
        anchors.fill: parent
        onClicked: Quickshell.execDetached(["pavucontrol"])
        cursorShape: Qt.PointingHandCursor
    }
}