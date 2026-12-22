import Quickshell
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    visible: Notifications.latest !== null
    anchors.top: true
    anchors.right: true
    margins.top: 12
    margins.right: 12
    exclusiveZone: 0
    color: "transparent"
    implicitWidth: 360
    implicitHeight: content.implicitHeight + 24

    Rectangle {
        anchors.fill: parent
        radius: 12
        color: Theme.background
        border.width: 1
        border.color: Theme.accent

        Column {
            id: content
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 4

            BarText {
                width: parent.width
                text: Notifications.latest?.summary ?? ""
                elide: Text.ElideRight
            }

            BarText {
                width: parent.width
                text: Notifications.latest?.body ?? ""
                font.pixelSize: 15
                font.bold: false
                wrapMode: Text.Wrap
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: Notifications.latest?.dismiss()
        }
    }
}
