import Quickshell
import QtQuick
import qs.services

BarModule {
    text: "󰣇"
    textFont: Style.iconFont
    onClicked: Quickshell.execDetached(["qs", "ipc", "call", "launcher", "toggle"])
}
