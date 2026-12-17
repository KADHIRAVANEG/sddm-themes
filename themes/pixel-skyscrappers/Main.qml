// PIXEL SKYSCRAPERS — sunset city silhouette.
import QtQuick 2.15
import QtQuick.Controls 2.15
import "components" as Common

Rectangle {
    id: viewport
    property color themeAccent: config.accent || "#ef91b8"
    readonly property bool compactMode: width < 1200 || height < 680
    readonly property real layoutScale: Math.min(width / 1920, height / 1080)
    width: 1920
    height: 1080
    color: "#11131c"

    Common.AuthController { id: auth; passwordField: viewport.compactMode ? compact.passwordField : desktop.passwordField }
    Composition {
        id: desktop
        visible: !viewport.compactMode

        surface: "#ec181e31"
        foreground: "#e5eafb"
        fontFamily: "Monospace"
        cornerRadius: 0
        treatment: "pixel"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "PIXEL SKYSCRAPERS"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Composition {

        id: compact
        visible: viewport.compactMode

        surface: "#ec181e31"
        foreground: "#e5eafb"
        fontFamily: "Monospace"
        cornerRadius: 0
        treatment: "pixel"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "PIXEL SKYSCRAPERS"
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
        surface: "#ec181e31"
        foreground: "#e5eafb"
        cornerRadius: 0
        controlRadius: 0
        fontFamily: "Monospace"
        treatment: "pixel"
    }
    Common.LoginStatus {
        treatment: "pixel"
        signingInText: qsTr("Opening the skyline…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: viewport.themeAccent
        title: "PIXEL SKYSCRAPERS"
        fontFamily: (viewport.compactMode ? compact : desktop).fontFamily
        surface: (viewport.compactMode ? compact : desktop).surface
        foreground: (viewport.compactMode ? compact : desktop).foreground
        cornerRadius: (viewport.compactMode ? compact : desktop).cornerRadius
        controller: auth
    }
}
