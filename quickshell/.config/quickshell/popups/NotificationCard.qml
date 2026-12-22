import Quickshell.Services.Notifications
import QtQuick
import qs.services
import qs.bar

Rectangle {
    id: root
    required property Notification modelData
    implicitWidth: 360
    implicitHeight: content.implicitHeight + 24
    radius: 12
    color: Theme.background
    border.width: 1
    border.color: Theme.accent

    Timer {
        interval: 5000
        running: true
        onTriggered: Notifications.hidePopup(root.modelData)
    }
    Column {
        id: content
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 12
        spacing: 4

        BarText {
            width: parent.width
            text: root.modelData?.summary ?? ""
            elide: Text.ElideRight
        }

        BarText {
            width: parent.width
            text: root.modelData?.body ?? ""
            font.pixelSize: 15
            font.bold: false
            wrapMode: Text.Wrap
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.modelData?.dismiss()
    }
}
