pragma Singleton
import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root
    property var popups: []
    property bool panelOpen: false
    readonly property var all: server.trackedNotifications.values
    readonly property int count: all.length
    readonly property string status: count > 0 ? "notification" : "none"

    function hidePopup(notification) {
        root.popups = root.popups.filter(n => n !== notification);
    }

    function clearAll() {
        for (const notification of [...root.all])
            notification.dismiss();
    }
    function togglePanel() {
        root.panelOpen = !root.panelOpen;
    }

    function toggleDnd() {
    }

    IpcHandler {
        target: "notifications"

        function toggle(): void {
            root.togglePanel();
        }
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
