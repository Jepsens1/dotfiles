import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services

PanelWindow {
    id: root
    required property ShellScreen modelData
    screen: modelData
    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: Theme.barHeight
    color: "transparent"
    margins.top: 7

    RowLayout {
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 16
        BarLauncher {}
        BarWorkspaces {
            screenName: root.modelData?.name ?? ""
        }
    }

    RowLayout {
        anchors.centerIn: parent
        spacing: 9

        BarNotifications {}

        BarModule {
            text: Qt.formatDateTime(clock.date, "ddd, d. MMMM HH:mm")
            moduleColor: Theme.accent
            clickable: false
        }

        BarMedia {}
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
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
