pragma Singleton
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick

Singleton {
    id: root
    property var rules: []

    function forMonitor(name) {
        const mine = root.rules.filter(rule => rule.monitor === name);
        if (mine.length === 0)
            return [1, 2, 3, 4, 5];
        return mine.map(rule => Number(rule.workspaceString));
    }

    Process {
        id: load
        running: true
        command: ["hyprctl", "workspacerules", "-j"]
        stdout: StdioCollector {
            onStreamFinished: root.rules = JSON.parse(text)
        }
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "configreloaded")
                load.running = true;
        }
    }
}
