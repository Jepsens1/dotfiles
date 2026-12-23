import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.services

BarBox {
    id: root
    implicitWidth: row.implicitWidth + 6
    property string screenName: ""
    function workspacesFor(name) {
        if (name === "DP-2")
            return [6, 7];
        if (name.startsWith("HEADLESS"))
            return [8, 9];
        return [1, 2, 3, 4, 5];
    }

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 7

        Repeater {
            model: root.workspacesFor(root.screenName)

            Rectangle {
                id: box
                required property int modelData
                readonly property int number: modelData
                readonly property bool focused: Hyprland.focusedWorkspace?.id === number

                implicitWidth: label.implicitWidth + 2 * Style.spaceSmall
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
