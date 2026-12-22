import Quickshell.Networking
import QtQuick

BarModule {
    property NetworkDevice device: Networking.devices.values.find(d => d.connected) ?? null
    property string icon: device?.type === DeviceType.Wifi ? " " : " 󰈀"
    text: device ? device.name + icon : "Disconnected"
    moduleColor: device ? Theme.magenta : Theme.red
}
