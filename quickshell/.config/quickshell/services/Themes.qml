pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property var list: []

    Process {
        running: true
        command: ["sh", "-c", "cd ~/.config/theme/themes && grep -H '^name' */colors.toml"]
        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n");
                root.list = lines.map(line => ({
                            id: line.split("/")[0],
                            name: line.split('"')[1]
                        }));
            }
        }
    }
}
