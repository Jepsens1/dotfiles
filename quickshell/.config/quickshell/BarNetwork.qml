import Quickshell.Networking
import QtQuick

BarText {
    property NetworkDevice device: Networking.devices.values.find(d => d.connected) ?? null
    text: device?.name ?? "Disconnected"
    color: device ? Theme.foreground : Theme.red
}
