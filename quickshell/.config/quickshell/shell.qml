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
    Launcher {}
    Variants {
        model: Quickshell.screens

        Bar {}
    }
}
