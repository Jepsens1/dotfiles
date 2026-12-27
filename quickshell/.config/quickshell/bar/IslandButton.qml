import QtQuick
import qs.services

BarText {
    id: root
    signal clicked

    font.family: Style.iconFont
    font.pixelSize: Style.iconLarge
    color: area.containsMouse ? Theme.accent : Theme.foreground

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
