//@ pragma UseQApplication
import Quickshell
import qs.popups
import qs.bar

ShellRoot {
    VolumePopup {}
    NotificationPopup {}
    NotificationPanel {}
    Variants {
        model: Quickshell.screens

        Bar {}
    }
}
