import Quickshell.Services.Notifications
import QtQuick
import qs.services
import qs.bar

Rectangle {
    id: root
    required property Notification modelData
    property bool closing: false
    property bool dismissed: false
    implicitWidth: 360
    implicitHeight: content.implicitHeight + 24
    radius: 12
    color: Theme.background
    border.width: 1
    border.color: Theme.accent
    Component.onCompleted: slide.x = 0

    function close(dismiss) {
        dismissed = dismiss;
        closing = true;
        slide.x = 372;
    }

    function finish() {
        if (dismissed)
            modelData.dismiss();
        else
            Notifications.hidePopup(modelData);
    }

    transform: Translate {
        id: slide
        x: 372

        Behavior on x {
            NumberAnimation {
                duration: 250
                easing.type: Easing.OutCubic
            }
        }

        onXChanged: {
            if (root.closing && x === 372)
                root.finish();
        }
    }
    Timer {
        interval: 5000
        running: true
        onTriggered: root.close(false)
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
        onClicked: root.close(true)
    }
}
