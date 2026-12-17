// UWU — monochrome fantasy world.
import QtQuick 2.15
import QtQuick.Controls 2.15
import "components" as Common

Rectangle {
    id: viewport
    property color themeAccent: config.accent || "#c4d8ea"
    readonly property bool compactMode: width < 1200 || height < 680
    readonly property real layoutScale: Math.min(width / 1920, height / 1080)
    width: 1920
    height: 1080
    color: "#11131c"

    Common.AuthController { id: auth; passwordField: viewport.compactMode ? compact.passwordField : desktop.passwordField }
    Composition {
        id: desktop
        visible: !viewport.compactMode

        surface: "#e5212935"
        foreground: "#e4edf5"
        fontFamily: "serif"
        cornerRadius: 8
        treatment: "panel"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "UWU"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Composition {

        id: compact
        visible: viewport.compactMode

        surface: "#e5212935"
        foreground: "#e4edf5"
        fontFamily: "serif"
        cornerRadius: 8
        treatment: "panel"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "UWU"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Common.SystemBar {
        anchors.right: viewport.compactMode ? undefined : parent.right
        anchors.rightMargin: viewport.compactMode ? 0 : 30
        anchors.horizontalCenter: viewport.compactMode ? parent.horizontalCenter : undefined
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 18
        controller: auth
        accent: viewport.themeAccent
        surface: "#e5212935"
        foreground: "#e4edf5"
        cornerRadius: 8
        controlRadius: 4
        fontFamily: "serif"
        treatment: "panel"
    }
    Common.LoginStatus {
        treatment: "panel"
        signingInText: qsTr("Crossing the veil…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: viewport.themeAccent
        title: "UWU"
        fontFamily: (viewport.compactMode ? compact : desktop).fontFamily
        surface: (viewport.compactMode ? compact : desktop).surface
        foreground: (viewport.compactMode ? compact : desktop).foreground
        cornerRadius: (viewport.compactMode ? compact : desktop).cornerRadius
        controller: auth
    }
}
