import Quickshell.Networking
import QtQuick
import qs.services

BarModule {
    readonly property NetworkDevice device: Networking.devices.values.find(d => d.connected) ?? null
    readonly property string icon: device?.type === DeviceType.Wifi ? " " : " 󰈀"
    clickable: false
    text: device ? device.name + icon : "Disconnected"
    moduleColor: device ? Theme.magenta : Theme.red
}
