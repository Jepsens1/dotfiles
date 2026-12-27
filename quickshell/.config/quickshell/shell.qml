//@ pragma UseQApplication
import Quickshell
import qs.popups
import qs.bar

ShellRoot {
    NotificationPopup {}
    PowerMenu {}
    ThemeMenu {}
    Launcher {}
    Variants {
        model: Quickshell.screens
        Bar {}
    }
}
