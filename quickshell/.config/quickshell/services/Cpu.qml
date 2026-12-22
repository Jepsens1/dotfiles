pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property real usage: 0
    property real lastTotal: 0
    property real lastIdle: 0

    FileView {
        id: stat
        path: "/proc/stat"
        onLoaded: {
            const numbers = text().split("\n")[0].trim().split(/\s+/).slice(1, 9).map(Number);
            const total = numbers.reduce((sum, n) => sum + n, 0);
            const idle = numbers[3] + numbers[4];

            if (root.lastTotal > 0)
                root.usage = 1 - (idle - root.lastIdle) / (total - root.lastTotal);

            root.lastTotal = total;
            root.lastIdle = idle;
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: stat.reload()
    }
}
