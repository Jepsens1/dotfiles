import Quickshell.Networking
import QtQuick

BarModule {
    property NetworkDevice device: Networking.devices.values.find(d => d.connected) ?? null
    text: device?.name ?? "Disconnected"
    moduleColor: device ? Theme.magenta : Theme.red
}
