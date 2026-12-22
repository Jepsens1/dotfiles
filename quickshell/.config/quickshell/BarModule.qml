import QtQuick

Rectangle {
    id: root
    property alias text: label.text
    property alias textSize: label.font.pixelSize
    property color moduleColor: Theme.foreground
    property real maxTextWidth: 1000
    property bool clickable: true
    signal clicked(var mouse)
    signal scrolled(var wheel)

    implicitWidth: label.width + 22
    implicitHeight: 29
    radius: height / 2
    color: area.containsMouse ? root.moduleColor : Theme.background

    Behavior on color {
        ColorAnimation {
            duration: 300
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
