import Quickshell
import QtQuick

BarModule {
    function volumeIcon() {
        if (Audio.muted || Audio.volume === 0)
            return "";
        if (Audio.volume < 0.5)
            return "";
        return "";
    }

    text: Audio.muted ? volumeIcon() : (Audio.volume * 100).toFixed(2) + "% " + volumeIcon()
    moduleColor: Audio.muted ? Theme.red : Theme.teal
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Audio.toggleMute();
        else
            Quickshell.execDetached(["pavucontrol"]);
    }
    onScrolled: wheel => Audio.changeVolume(wheel.angleDelta.y / 120 * 0.01)
}
