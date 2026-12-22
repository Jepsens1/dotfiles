import Quickshell
import QtQuick

PanelWindow {
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 32
    color: Theme.background

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Text {
        text: Qt.formatDateTime(clock.date, "ddd, d. MMMM, HH:mm")
        color: Theme.foreground
        anchors.centerIn: parent
    }
}