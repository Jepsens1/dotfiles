import QtQuick
import QtQuick.Controls
import qs.services

Column {
    id: root
    property date time
    spacing: Style.spaceSmall

    BarText {
        anchors.horizontalCenter: parent.horizontalCenter
        text: root.time.toLocaleString(Style.locale, "dddd d. MMMM")
        font.pixelSize: 24
        color: Theme.accent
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
        month: root.time.getMonth()
        year: root.time.getFullYear()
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
