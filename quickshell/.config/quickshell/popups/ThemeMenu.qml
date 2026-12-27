import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import Qt.labs.folderlistmodel
import qs.services
import qs.bar

PanelWindow {
    id: root
    property int theme: 0
    property int wallpaper: 0
    property string current: ""
    readonly property int columns: 3
    readonly property int previewWidth: 272
    readonly property string home: Quickshell.env("HOME")

    function toggle() {
        root.visible = !root.visible;
        if (root.visible)
            findCurrent.running = true;
    }

    function pickTheme(index) {
        root.theme = index;
        root.pickWallpaper();
    }

    function pickWallpaper() {
        const name = root.current.split("/").pop();
        root.wallpaper = Math.max(0, files.indexOf(files.folder + "/" + name));
    }
    function apply() {
        const id = Themes.list[root.theme].id;
        const path = files.get(root.wallpaper, "filePath");
        root.visible = false;
        Quickshell.execDetached([root.home + "/.local/bin/theme-apply", id, path]);
    }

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
        target: "themes"

        function toggle(): void {
            root.toggle();
        }
    }
    Process {
        id: findCurrent
        command: ["readlink", "-f", root.home + "/.cache/theme/current-wallpaper"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.current = text.trim();
                const id = root.current.split("/").slice(-2)[0];
                root.pickTheme(Math.max(0, Themes.list.findIndex(t => t.id === id)));
            }
        }
    }

    FolderListModel {
        id: files
        folder: "file://" + root.home + "/.local/share/wallpapers/" + (Themes.list[root.theme]?.id ?? "")
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.webp"]
        showDirs: false
        onStatusChanged: {
            if (status === FolderListModel.Ready)
                root.pickWallpaper();
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.visible = false
    }

    Rectangle {
        anchors.centerIn: parent
        width: root.columns * root.previewWidth + (root.columns - 1) * Style.spaceMedium + 2 * Style.spaceLarge
        height: column.height + 2 * Style.spaceLarge
        radius: Style.radius
        color: Theme.background
        border.width: Style.border
        border.color: Theme.accent
        focus: true
        Keys.onEscapePressed: root.toggle()
        Keys.onTabPressed: root.pickTheme((root.theme + 1) % Themes.list.length)
        Keys.onLeftPressed: root.wallpaper = Math.max(root.wallpaper - 1, 0)
        Keys.onRightPressed: root.wallpaper = Math.min(root.wallpaper + 1, files.count - 1)
        Keys.onReturnPressed: root.apply()

        Column {
            id: column
            anchors.centerIn: parent
            spacing: Style.spaceLarge

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Style.spaceMedium

                Repeater {
                    model: Themes.list

                    Rectangle {
                        id: tab
                        required property var modelData
                        required property int index
                        readonly property bool active: index === root.theme

                        width: label.width + 2 * Style.spaceLarge
                        height: 36
                        radius: height / 2
                        color: active ? Theme.accent : "transparent"

                        BarText {
                            id: label
                            anchors.centerIn: parent
                            text: tab.modelData.name
                            color: tab.active ? Theme.background : Theme.foreground
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.pickTheme(tab.index)
                        }
                    }
                }
            }

            Grid {
                columns: root.columns
                spacing: Style.spaceMedium

                Repeater {
                    model: files

                    Rectangle {
                        id: card
                        required property url fileUrl
                        required property int index

                        width: root.previewWidth
                        height: width * 9 / 16
                        color: Theme.gutter
                        border.width: index === root.wallpaper ? 3 : 0
                        border.color: Theme.accent

                        Image {
                            anchors.fill: parent
                            anchors.margins: 3
                            source: card.fileUrl
                            sourceSize.width: 2 * root.previewWidth
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.wallpaper = card.index;
                                root.apply();
                            }
                        }
                    }
                }
            }
        }
    }
}
