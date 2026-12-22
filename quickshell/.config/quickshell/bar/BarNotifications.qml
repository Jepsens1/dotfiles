import Quickshell
import Quickshell.Io
import QtQuick
import qs.services

BarModule {
    id: root
    textSize: 22
    readonly property var icons: ({
            "none": "󰂜",
            "notification": "󱅫",
            "dnd-none": "󰪓",
            "dnd-notification": "󰂠"
        })
    property string status: "none"

    text: root.icons[root.status] ?? root.icons["none"]
    moduleColor: Theme.foreground
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Quickshell.execDetached(["swaync-client", "-d", "-sw"]);
        else
            Quickshell.execDetached(["swaync-client", "-t", "-sw"]);
    }

    Process {
        running: true
        command: ["swaync-client", "-swb"]
        stdout: SplitParser {
            onRead: line => root.status = JSON.parse(line).alt
        }
    }
}
