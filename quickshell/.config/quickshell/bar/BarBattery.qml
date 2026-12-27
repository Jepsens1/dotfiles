import Quickshell.Services.UPower
import QtQuick
import qs.services

BarModule {
    id: root
    readonly property var battery: UPower.displayDevice
    property real level: battery.percentage
    property bool charging: !UPower.onBattery

    visible: battery.isLaptopBattery
    clickable: false
    text: Math.round(root.level * 100) + "% " + (root.charging ? "󰂄" : "󰁹")
    moduleColor: Math.round(root.level * 100) < 15 && !root.charging ? Theme.red : Theme.teal
}
