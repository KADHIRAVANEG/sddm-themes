import QtQuick 2.15

Item {
    id: shell
    property var controller
    property var passwordField
    property color accent: "#ffffff"
    property color surface: "#ed171717"
    property color foreground: "#ffffff"
    property string fontFamily: "sans-serif"
    property real cornerRadius: 0
    property string treatment: "panel"
    property string title
    property url wallpaperSource
    property url fallbackSource
    property string clockText: Qt.formatTime(new Date(), "HH:mm")
    readonly property real unit: Math.min(width / 800, height / 600, 1.35)
    onVisibleChanged: if (visible && passwordField) passwordField.forceActiveFocus()
    Timer { interval: 1000; running: shell.visible; repeat: true; onTriggered: shell.clockText = Qt.formatTime(new Date(), "HH:mm") }
    Wallpaper { anchors.fill: parent; source: shell.wallpaperSource; fallbackSource: shell.fallbackSource }
}
