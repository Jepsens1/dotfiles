pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    property color background: colors.background
    property color foreground: colors.foreground
    property color accent: colors.accent
    property color gutter: colors.gutter
    property color comment: colors.comment
    property color red: colors.red

    FileView {
        path: Quickshell.env("HOME") + "/.cache/theme/colors.json"
        watchChanges: true
        onFileChanged: reload()

        JsonAdapter {
            id: colors
            property color background: "#1a1b26"
            property color foreground: "#c0caf5"
            property color accent: "#7aa2f7"
            property color gutter: "#3b4261"
            property color comment: "#565f89"
            property color red: "#f7768e"
        }
    }
}
