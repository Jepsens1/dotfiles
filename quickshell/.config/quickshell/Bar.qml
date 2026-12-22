import Quickshell
import QtQuick
import QtQuick.Layouts

PanelWindow {
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 29
    color: "transparent"
    margins.bottom: 7

    BarWorkspaces {
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.verticalCenter: parent.verticalCenter
    }
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    BarModule {
        id: clockText
        text: Qt.formatDateTime(clock.date, "ddd, d. MMMM, HH:mm")
        moduleColor: Theme.accent
        anchors.centerIn: parent
    }

    BarMedia {
        anchors.left: clockText.right
        anchors.leftMargin: 9
        anchors.verticalCenter: parent.verticalCenter
    }
    RowLayout {
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 9

        BarUpdates {}
        BarCpu {}
        BarVolume {}
        BarNetwork {}
        BarTray {}
    }
}
