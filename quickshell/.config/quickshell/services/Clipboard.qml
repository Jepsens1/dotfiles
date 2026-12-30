pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property var items: []

    function refresh() {
        load.running = true;
    }

    function copy(item) {
        Quickshell.execDetached(["sh", "-c", 'cliphist decode "$1" | wl-copy', "sh", item.id]);
    }

    Process {
        id: load
        command: ["cliphist", "list"]
        stdout: StdioCollector {
            onStreamFinished: root.items = text.split("\n").filter(line => line !== "").map(line => {
                const tab = line.indexOf("\t");
                return {
                    id: line.slice(0, tab),
                    name: line.slice(tab + 1),
                    icon: "",
                    picture: line.includes("\t[[ binary data")
                };
            })
        }
    }
}
