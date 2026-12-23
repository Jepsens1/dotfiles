pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property var bars: []

    Process {
        running: Media.player?.isPlaying ?? false
        command: ["cava", "-p", Quickshell.shellPath("cava.conf")]
        stdout: SplitParser {
            onRead: line => root.bars = line.split(";").map(n => Number(n) / 100)
        }
    }
}
