import Quickshell
import QtQuick

BarText {
    text: "CPU " + (Cpu.usage * 100).toFixed(2) + "%"
    color: Cpu.usage < 0.8 ? Theme.foreground : Theme.red

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Quickshell.execDetached(["ghostty", "--title=btop", "-e", "btop"])
    }
}
