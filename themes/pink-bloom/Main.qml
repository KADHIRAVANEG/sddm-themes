import QtQuick 2.15
import QtQuick.Controls 2.15
import "components" as Common

Rectangle {
    id: viewport

    property color themeAccent: config.accent || "#e91e63"
    readonly property bool compactMode: width < 1200 || height < 680
    readonly property real layoutScale: Math.min(width / 1920, height / 1080)

    width: 1920
    height: 1080
    color: "#000000"
    Common.AuthController { id: auth; passwordField: viewport.compactMode ? compact.passwordField : desktop.passwordField }
    Composition {
        id: desktop
        visible: !viewport.compactMode

        surface: "#f2ffebf0"
        foreground: "#77324f"
        fontFamily: "sans-serif"
        cornerRadius: 26
        treatment: "pill"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "PINK BLOOM"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Composition {

        id: compact
        visible: viewport.compactMode

        surface: "#f2ffebf0"
        foreground: "#77324f"
        fontFamily: "sans-serif"
        cornerRadius: 26
        treatment: "pill"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "PINK BLOOM"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Common.SystemBar {
        id: systemBar
        anchors.right: viewport.compactMode ? undefined : parent.right
        anchors.rightMargin: viewport.compactMode ? 0 : 40
        anchors.horizontalCenter: viewport.compactMode ? parent.horizontalCenter : undefined
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        controller: auth
        accent: viewport.themeAccent
        surface: "#f2ffebf0"
        foreground: "#77324f"
        cornerRadius: 26
        controlRadius: 22
        fontFamily: "sans-serif"
        treatment: "pill"
    }

    Common.LoginStatus {
        treatment: "pill"
        signingInText: qsTr("Opening the garden…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: viewport.themeAccent
        title: "PINK BLOOM"
        fontFamily: (viewport.compactMode ? compact : desktop).fontFamily
        surface: (viewport.compactMode ? compact : desktop).surface
        foreground: (viewport.compactMode ? compact : desktop).foreground
        cornerRadius: (viewport.compactMode ? compact : desktop).cornerRadius
        controller: auth
    }
}
