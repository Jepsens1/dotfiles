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
    implicitHeight: 600
    exclusiveZone: Style.barHeight
    color: "transparent"
    margins.top: Style.barMargin
    mask: Region {
        item: strip

        Region {
            item: island
        }
    }

    Item {
        id: strip
        width: parent.width
        height: Style.barHeight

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
            anchors.right: parent.right
            anchors.rightMargin: Style.spaceMedium
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.barSpacing

            BarUpdates {}
            BarCpu {}
            BarBattery {}
            BarNetwork {}
            BarTray {}
        }
    }

    Island {
        id: island
        anchors.horizontalCenter: parent.horizontalCenter
        time: clock.date
        screenName: root.modelData?.name ?? ""
    }
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
