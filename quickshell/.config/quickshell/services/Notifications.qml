pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root
    property Notification latest: null
    readonly property int count: server.trackedNotifications.values.length
    readonly property string status: count > 0 ? "notification" : "none"

    function togglePanel() {
    }

    function toggleDnd() {
    }

    NotificationServer {
        id: server
        onNotification: notification => {
            notification.tracked = true;
            root.latest = notification;
            hideNotification.restart();
        }
    }

    Timer {
        id: hideNotification
        interval: 5000 // milliseconds
        onTriggered: {
            root.latest = null;
        }
    }
}
