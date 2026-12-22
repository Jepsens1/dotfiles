import Quickshell.Services.Notifications
import QtQuick
import qs.services
import qs.bar

Rectangle {
    id: root
    required property Notification modelData
    property bool inPanel: false
    property bool closing: false
    property bool dismissed: false
    property NotificationAction action: null
    implicitWidth: 360
    implicitHeight: content.implicitHeight + 24
    radius: 12
    color: Theme.background
    border.width: 1
    border.color: Theme.accent
    Component.onCompleted: slide.x = 0

    function close(dismiss) {
        if (closing)
            return;
        dismissed = dismiss;
        closing = true;
        slide.x = 372;
    }

    function run(chosen) {
        if (inPanel) {
            chosen.invoke();
            return;
        }
        action = chosen;
        close(false);
    }
    function finish() {
        action?.invoke();
        if (dismissed)
            modelData?.dismiss();
        else
            Notifications.hidePopup(modelData);
    }

    transform: Translate {
        id: slide
        x: root.inPanel ? 0 : 372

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
        running: !root.inPanel
        onTriggered: root.close(false)
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            const main = root.modelData?.actions.find(a => a.identifier === "default");
            if (main)
                root.run(main);
            else
                root.close(true);
        }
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

        Row {
            spacing: 8
            topPadding: 6
            visible: buttons.count > 0

            Repeater {
                id: buttons
                model: root.modelData?.actions.filter(a => a.identifier !== "default") ?? []

                Rectangle {
                    id: button
                    required property NotificationAction modelData
                    implicitWidth: label.implicitWidth + 24
                    implicitHeight: 28
                    radius: height / 2
                    color: Theme.accent

                    BarText {
                        id: label
                        anchors.centerIn: parent
                        text: button.modelData.text
                        font.pixelSize: 14
                        color: Theme.background
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.run(button.modelData)
                    }
                }
            }
        }
    }
}
