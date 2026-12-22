pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    readonly property color background: colors.background
    readonly property color foreground: colors.foreground
    readonly property color accent: colors.accent
    readonly property color gutter: colors.gutter
    readonly property color comment: colors.comment
    readonly property color red: colors.red
    readonly property color yellow: colors.yellow
    readonly property color orange: colors.orange
    readonly property color magenta: colors.magenta
    readonly property color teal: colors.teal
    readonly property color purple: colors.purple
    readonly property int barHeight: 29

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
            property color yellow: "#e0af68"
            property color orange: "#ff9e64"
            property color magenta: "#bb9af7"
            property color teal: "#1abc9c"
            property color purple: "#9d7cd8"
        }
    }
}
