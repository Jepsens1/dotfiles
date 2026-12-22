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
    property color yellow: colors.yellow
    property color orange: colors.orange
    property color magenta: colors.magenta
    property color teal: colors.teal
    property color purple: colors.purple
    property int barHeight: 29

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
