pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property int count: 0

    function refresh() {
        check.running = true;
    }

    Process {
        id: check
        command: ["sh", "-c", "checkupdates | wc -l"]
        stdout: StdioCollector {
            onStreamFinished: root.count = Number(text)
        }
    }

    Timer {
        interval: 3600000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.refresh()
    }
}
