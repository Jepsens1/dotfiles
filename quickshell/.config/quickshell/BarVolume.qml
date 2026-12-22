import Quickshell
import QtQuick

BarModule {
    text: Audio.muted ? "Muted" : Math.round(Audio.volume * 100) + "%"
    moduleColor: Audio.muted ? Theme.red : Theme.teal
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Audio.toggleMute();
        else
            Quickshell.execDetached(["pavucontrol"]);
    }
    onScrolled: wheel => Audio.changeVolume(wheel.angleDelta.y / 120 * 0.01)
}
