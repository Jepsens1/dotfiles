pragma Singleton
import Quickshell
import QtQuick

Singleton {
    // Space between and around things, in pixels
    readonly property int spaceTiny: 4
    readonly property int spaceSmall: 8
    readonly property int spaceMedium: 12
    readonly property int spaceLarge: 16

    // Fonts, and sizes of text and icons
    readonly property string font: "Inter"
    readonly property string iconFont: "JetBrainsMono Nerd Font Propo"
    readonly property int textSmall: 15
    readonly property int textNormal: 18
    readonly property int textLarge: 20
    readonly property int iconSmall: 20
    readonly property int iconNormal: 22
    readonly property int iconLarge: 36

    // Boxes: corners, border and notification width
    readonly property int radius: 12
    readonly property int border: 1
    readonly property int cardWidth: 360

    // Bar
    readonly property int barHeight: 29
    readonly property int barMargin: 7 // above the bar
    readonly property int barSpacing: 9 // between modules
    readonly property int barPadding: 11 // left and right inside a module

    // Language for days and months
    readonly property var locale: Qt.locale("da_DK")

    // Animations, in milliseconds
    readonly property int animation: 250
}
