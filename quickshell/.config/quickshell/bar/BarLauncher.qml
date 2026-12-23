import Quickshell
import QtQuick

BarModule {
    text: "󰣇"
    onClicked: Quickshell.execDetached(["qs", "ipc", "call", "launcher", "toggle"])
}
