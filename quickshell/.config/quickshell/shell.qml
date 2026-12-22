//@ pragma UseQApplication
import Quickshell
import qs.popups
import qs.bar

ShellRoot {
    VolumePopup {}
    NotificationPopup {}
    Variants {
        model: Quickshell.screens

        Bar {}
    }
}
