import QtQuick
import qs.services

BarModule {
    id: root
    textSize: Style.iconNormal
    textFont: Style.iconFont
    readonly property var icons: ({
            "none": "󰂜",
            "notification": "󱅫",
            "dnd-none": "󰪓",
            "dnd-notification": "󰂠"
        })

    text: root.icons[Notifications.status] ?? root.icons["none"]
    moduleColor: Theme.foreground
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Notifications.toggleDnd();
        else
            Notifications.togglePanel();
    }
}
