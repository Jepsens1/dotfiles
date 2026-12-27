import QtQuick
import QtQuick.Controls
import qs.services

Column {
    id: root
    property date time
    property bool active: false
    property int offset: 0
    readonly property date shown: new Date(time.getFullYear(), time.getMonth() + offset, 1)
    spacing: Style.spaceSmall
    onActiveChanged: offset = 0
    Item {
        width: parent.width
        height: title.height

        IslandButton {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: "󰅁"
            font.pixelSize: 24
            onClicked: root.offset--
        }

        BarText {
            id: title
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.offset === 0 ? root.time.toLocaleString(Style.locale, "dddd d. MMMM") : root.shown.toLocaleString(Style.locale, "MMMM yyyy")
            font.pixelSize: 24
            color: Theme.accent

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: root.offset = 0
            }
        }

        IslandButton {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            text: "󰅂"
            font.pixelSize: 24
            onClicked: root.offset++
        }
    }

    DayOfWeekRow {
        width: parent.width
        locale: Style.locale

        delegate: BarText {
            required property string shortName
            text: shortName
            font.pixelSize: Style.textSmall
            color: Theme.comment
            horizontalAlignment: Text.AlignHCenter
        }
    }

    MonthGrid {
        id: grid
        width: parent.width
        height: 180
        month: root.shown.getMonth()
        year: root.shown.getFullYear()
        locale: Style.locale

        delegate: Item {
            id: day
            required property var model
            readonly property bool today: model.today
            readonly property bool thisMonth: model.month === grid.month

            Rectangle {
                anchors.centerIn: parent
                width: 28
                height: 28
                radius: height / 2
                color: day.today ? Theme.accent : "transparent"
            }

            BarText {
                anchors.centerIn: parent
                text: day.model.day
                font.pixelSize: Style.textSmall
                color: day.today ? Theme.background : day.thisMonth ? Theme.foreground : Theme.gutter
            }
        }
    }
}
