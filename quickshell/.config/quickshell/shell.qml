//@ pragma UseQApplication
import Quickshell
import qs.popups
import qs.bar

ShellRoot {
    VolumePopup {}
    Variants {
        model: Quickshell.screens

        Bar {}
    }
}
