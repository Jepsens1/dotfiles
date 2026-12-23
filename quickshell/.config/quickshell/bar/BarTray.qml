import Quickshell.Services.SystemTray
import Quickshell.Widgets
import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services

BarBox {
    implicitWidth: row.implicitWidth + 2 * Style.barPadding
    visible: SystemTray.items.values.length > 0

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 10

        Repeater {
            model: SystemTray.items

            IconImage {
                id: icon
                required property SystemTrayItem modelData
                implicitSize: Style.iconSmall
                source: icon.modelData.icon

                QsMenuAnchor {
                    id: menu
                    menu: icon.modelData.menu
                    anchor.item: icon
                }

                MouseArea {
                    acceptedButtons: Qt.LeftButton | Qt.RightButton
                    cursorShape: Qt.PointingHandCursor
                    anchors.fill: parent
                    onClicked: mouse => {
                        if (mouse.button === Qt.RightButton)
                            menu.open();
                        else
                            icon.modelData.activate();
                    }
                }
            }
        }
    }
}
