import Quickshell
import QtQuick

BarModule {
    text: "󰣇"
    onClicked: Quickshell.execDetached(["walker"])
}
