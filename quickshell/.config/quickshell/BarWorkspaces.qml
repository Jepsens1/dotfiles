import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

Rectangle {
    implicitWidth: row.implicitWidth + 6
    implicitHeight: 29
    radius: height / 2
    color: Theme.background

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 7

        Repeater {
            model: 5

            Rectangle {
                id: box
                required property int index
                property int number: index + 1
                property bool focused: Hyprland.focusedWorkspace?.id === number

                implicitWidth: label.implicitWidth + 16
                implicitHeight: 23
                radius: height / 2
                color: box.focused ? Theme.accent : "transparent"

                BarText {
                    id: label
                    anchors.centerIn: parent
                    text: box.number
                    color: box.focused ? Theme.background : Theme.comment
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = ${box.number} })`)
                    cursorShape: Qt.PointingHandCursor
                }
            }
        }
    }
}
