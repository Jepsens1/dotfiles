import Quickshell.Services.Notifications
import QtQuick
import qs.services
import qs.bar

Rectangle {
    id: root
    required property Notification modelData
    readonly property int hiddenX: Style.cardWidth + Style.spaceMedium
    property bool inPanel: false
    property bool closing: false
    property bool dismissed: false
    property NotificationAction action: null
    implicitWidth: Style.cardWidth
    implicitHeight: content.implicitHeight + 2 * Style.spaceMedium
    radius: Style.radius
    color: Theme.background
    border.width: Style.border
    border.color: Theme.accent
    Component.onCompleted: slide.x = 0

    function close(dismiss) {
        if (closing)
            return;
        dismissed = dismiss;
        closing = true;
        slide.x = hiddenX;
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
        x: root.inPanel ? 0 : root.hiddenX

        Behavior on x {
            NumberAnimation {
                duration: Style.animation
                easing.type: Easing.OutCubic
            }
        }

        onXChanged: {
            if (root.closing && x === root.hiddenX)
                root.finish();
        }
    }
    Timer {
        interval: 5000 // milliseconds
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
        anchors.margins: Style.spaceMedium
        spacing: Style.spaceTiny

        BarText {
            width: parent.width
            text: root.modelData?.summary ?? ""
            elide: Text.ElideRight
        }

        BarText {
            width: parent.width
            text: root.modelData?.body ?? ""
            font.pixelSize: Style.textSmall
            font.bold: false
            wrapMode: Text.Wrap
        }

        Row {
            spacing: Style.spaceSmall
            topPadding: Style.spaceSmall
            visible: buttons.count > 0

            Repeater {
                id: buttons
                model: root.modelData?.actions.filter(a => a.identifier !== "default") ?? []

                Rectangle {
                    id: button
                    required property NotificationAction modelData
                    implicitWidth: label.implicitWidth + 2 * Style.spaceMedium
                    implicitHeight: 28
                    radius: height / 2
                    color: Theme.accent

                    BarText {
                        id: label
                        anchors.centerIn: parent
                        text: button.modelData.text
                        font.pixelSize: Style.textSmall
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
