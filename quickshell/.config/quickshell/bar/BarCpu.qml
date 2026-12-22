import Quickshell
import QtQuick
import qs.services

BarModule {
    text: (Cpu.usage * 100).toFixed(2) + "% "
    moduleColor: Cpu.usage < 0.8 ? Theme.yellow : Theme.red
    onClicked: Quickshell.execDetached(["uwsm", "app", "--", "ghostty", "--title=btop", "-e", "btop"])
}
