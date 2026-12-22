pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property string status: "none"

    function togglePanel() {
        Quickshell.execDetached(["swaync-client", "-t", "-sw"]);
    }

    function toggleDnd() {
        Quickshell.execDetached(["swaync-client", "-d", "-sw"]);
    }

    Process {
        running: true
        command: ["swaync-client", "-swb"]
        stdout: SplitParser {
            onRead: line => root.status = JSON.parse(line).alt
        }
    }
}
