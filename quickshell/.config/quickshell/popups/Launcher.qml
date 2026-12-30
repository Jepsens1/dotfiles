import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import qs.services
import qs.bar

PanelWindow {
    id: root
    readonly property bool history: search.text.startsWith(":")
    readonly property var results: {
        const query = search.text.toLowerCase();
        if (root.history)
            return Clipboard.items.filter(item => item.name.toLowerCase().includes(query.slice(1).trim()));
        const rank = app => app.name.toLowerCase().startsWith(query) ? 0 : 1;
        const apps = DesktopEntries.applications.values;
        return apps.filter(app => app.name.toLowerCase().includes(query)).sort((a, b) => rank(a) - rank(b) || a.name.localeCompare(b.name));
    }

    function toggle() {
        search.text = "";
        list.currentIndex = 0;
        root.visible = !root.visible;
    }

    function launch(app) {
        if (!app)
            return;
        root.visible = false;
        if (root.history)
            Clipboard.copy(app);
        else if (app.runInTerminal)
            Quickshell.execDetached(["uwsm", "app", "--", "ghostty", "-e", ...app.command]);
        else
            Quickshell.execDetached(["uwsm", "app", "--", app.id + ".desktop"]);
    }

    onHistoryChanged: if (root.history)
        Clipboard.refresh()

    visible: false
    screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? null
    anchors.top: true
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    exclusiveZone: -1
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    IpcHandler {
        target: "launcher"

        function toggle(): void {
            root.toggle();
        }

        function clipboard(): void {
            root.toggle();
            search.text = ":";
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }
    Rectangle {
        anchors.centerIn: parent
        width: 720
        height: 480
        radius: Style.radius
        color: Theme.background
        border.width: Style.border
        border.color: Theme.accent

        TextInput {
            id: search
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: Style.spaceLarge
            color: Theme.foreground
            font.family: Style.font
            font.pixelSize: Style.textLarge
            focus: true
            Keys.onEscapePressed: root.toggle()
            onTextChanged: list.currentIndex = 0
            Keys.onDownPressed: list.incrementCurrentIndex()
            Keys.onUpPressed: list.decrementCurrentIndex()
            Keys.onReturnPressed: root.launch(root.results[list.currentIndex])

            BarText {
                text: "Search"
                font.pixelSize: Style.textLarge
                color: Theme.comment
                visible: search.text === ""
            }
        }
        ListView {
            id: list
            anchors.top: search.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: Style.spaceMedium
            clip: true
            highlightMoveDuration: 100
            model: ScriptModel {
                values: root.results
            }

            delegate: Rectangle {
                id: row
                required property var modelData
                readonly property bool picture: modelData.picture ?? false

                width: list.width
                height: picture ? 120 : 44
                radius: Style.radius
                color: ListView.isCurrentItem ? Theme.gutter : "transparent"

                IconImage {
                    id: icon
                    anchors.left: parent.left
                    anchors.leftMargin: Style.spaceMedium
                    anchors.verticalCenter: parent.verticalCenter
                    implicitSize: 26
                    source: Quickshell.iconPath(row.modelData.icon, true)
                }
                Process {
                    running: row.picture
                    command: ["sh", "-c", 'cliphist decode "$1" | base64 -w0', "sh", row.modelData.id]
                    stdout: StdioCollector {
                        onStreamFinished: preview.source = "data:image/png;base64," + text
                    }
                }

                Image {
                    id: preview
                    anchors.left: icon.right
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: Style.spaceMedium
                    anchors.topMargin: Style.spaceSmall
                    anchors.bottomMargin: Style.spaceSmall
                    visible: row.picture
                    fillMode: Image.PreserveAspectFit
                    horizontalAlignment: Image.AlignLeft
                    sourceSize.height: 240
                    asynchronous: true
                    cache: false
                }

                BarText {
                    anchors.left: icon.right
                    anchors.leftMargin: Style.spaceMedium
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: Style.spaceMedium
                    elide: Text.ElideRight
                    textFormat: Text.PlainText
                    text: row.modelData.name
                    visible: !row.picture
                }
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.launch(row.modelData)
                }
            }
        }
    }
}
