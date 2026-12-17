import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "components" as Common

Rectangle {
    id: viewport

    property color themeAccent: config.accent || "#03a9f4"
    readonly property bool compactMode: width < 1200 || height < 680
    readonly property real layoutScale: Math.min(width / 1920, height / 1080)

    width: 1920
    height: 1080
    color: "#101217"
    Common.AuthController { id: auth; passwordField: viewport.compactMode ? compact.passwordField : desktop.passwordField }
    Composition {
        id: desktop
        visible: !viewport.compactMode

        surface: "#ee071e2a"
        foreground: "#c9f0ff"
        fontFamily: "sans-serif"
        cornerRadius: 24
        treatment: "pill"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "OCEAN JAR"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }
    Composition {

        id: compact
        visible: viewport.compactMode

        surface: "#ee071e2a"
        foreground: "#c9f0ff"
        fontFamily: "sans-serif"
        cornerRadius: 24
        treatment: "pill"

        anchors.fill: parent

        controller: auth
        accent: viewport.themeAccent
        title: "OCEAN JAR"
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
        surface: "#ee071e2a"
        foreground: "#c9f0ff"
        cornerRadius: 24
        controlRadius: 20
        fontFamily: "sans-serif"
        treatment: "pill"
    }

    Common.LoginStatus {
        treatment: "pill"
        signingInText: qsTr("Unlocking the ocean…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: viewport.themeAccent
        title: "OCEAN JAR"
        fontFamily: (viewport.compactMode ? compact : desktop).fontFamily
        surface: (viewport.compactMode ? compact : desktop).surface
        foreground: (viewport.compactMode ? compact : desktop).foreground
        cornerRadius: (viewport.compactMode ? compact : desktop).cornerRadius
        controller: auth
    }
}
