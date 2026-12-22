import Quickshell
import QtQuick
import qs.services

BarModule {
    function volumeIcon() {
        if (Audio.muted || Audio.volume === 0)
            return "";
        if (Audio.volume < 0.5)
            return "";
        return "";
    }

    text: Audio.muted ? volumeIcon() : Math.round(Audio.volume * 100) + "% " + volumeIcon()
    moduleColor: Audio.muted ? Theme.red : Theme.teal
    onClicked: mouse => {
        if (mouse.button === Qt.RightButton)
            Audio.toggleMute();
        else
            Quickshell.execDetached(["uwsm", "app", "--", "pavucontrol"]);
    }
    onScrolled: wheel => Audio.changeVolume(wheel.angleDelta.y / 120 * 0.01)
}
