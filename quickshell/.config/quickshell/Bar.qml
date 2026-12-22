import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

PanelWindow {
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 32
    color: Theme.background

    RowLayout {
        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12

        Repeater {
            model: 5
            Text {
                required property int index
                property int number: index + 1
                property bool focused: Hyprland.focusedWorkspace?.id === number
                text: number
                color: focused ? Theme.accent : Theme.comment
                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${number} })`)
                    cursorShape: Qt.PointingHandCursor
                }
            }
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Text {
        id: clockText
        text: Qt.formatDateTime(clock.date, "ddd, d. MMMM, HH:mm")
        color: Theme.foreground
        anchors.centerIn: parent
    }

    BarMedia {
        anchors.left: clockText.right
        anchors.leftMargin: 16
        anchors.verticalCenter: parent.verticalCenter
    }
    RowLayout {
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 16

        BarVolume {}
        BarNetwork {}
    }


}