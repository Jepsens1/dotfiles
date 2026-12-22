pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root
    property var popups: []
    readonly property int count: server.trackedNotifications.values.length
    readonly property string status: count > 0 ? "notification" : "none"

    function hidePopup(notification) {
        root.popups = root.popups.filter(n => n !== notification);
    }
    function togglePanel() {
    }

    function toggleDnd() {
    }

    NotificationServer {
        id: server
        actionsSupported: true
        onNotification: notification => {
            notification.tracked = true;
            notification.closed.connect(() => root.hidePopup(notification));
            root.popups = [...root.popups, notification];
        }
    }
}
