//@ pragma UseQApplication
import Quickshell
import qs.popups
import qs.bar

ShellRoot {
    VolumePopup {}
    NotificationPopup {}
    NotificationPanel {}
    PowerMenu {}
    ThemeMenu {}
    Variants {
        model: Quickshell.screens

        Bar {}
    }
}
