import QtQuick
import qs.services

BarBox {
    id: root
    property alias text: label.text
    property alias textSize: label.font.pixelSize
    property alias textFont: label.font.family
    property color moduleColor: Theme.foreground
    property real maxTextWidth: 1000
    property bool clickable: true
    signal clicked(var mouse)
    signal scrolled(var wheel)

    implicitWidth: label.width + 2 * Style.barPadding
    color: area.containsMouse ? root.moduleColor : Theme.background

    Behavior on color {
        ColorAnimation {
            duration: Style.animation
        }
    }

    BarText {
        id: label
        anchors.centerIn: parent
        width: Math.min(implicitWidth, root.maxTextWidth)
        elide: Text.ElideRight
        color: area.containsMouse ? Theme.background : root.moduleColor
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: root.clickable ? Qt.PointingHandCursor : Qt.ArrowCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mouse => root.clicked(mouse)
        onWheel: wheel => root.scrolled(wheel)
    }
}
