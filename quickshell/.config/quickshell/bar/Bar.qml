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
    implicitHeight: Style.barHeight
    color: "transparent"
    margins.top: Style.barMargin

    RowLayout {
        anchors.left: parent.left
        anchors.leftMargin: Style.spaceMedium
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.spaceLarge
        BarLauncher {}
        BarWorkspaces {
            screenName: root.modelData?.name ?? ""
        }
    }

    RowLayout {
        anchors.centerIn: parent
        spacing: Style.barSpacing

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
        anchors.rightMargin: Style.spaceMedium
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.barSpacing

        BarUpdates {}
        BarCpu {}
        BarVolume {}
        BarNetwork {}
        BarTray {}
    }
}
