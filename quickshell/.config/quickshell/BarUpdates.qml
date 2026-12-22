import Quickshell
import QtQuick

BarModule {
    visible: Updates.count > 0
    text: Updates.count + " "
    moduleColor: Theme.orange
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Updates.refresh();
        else
            Quickshell.execDetached(["uwsm", "app", "--", "ghostty", "-e", "yay", "-Syu"]);
    }
}
