import QtQuick 2.15
import QtQuick.Controls 2.15
import "components" as Common

Rectangle {
    id: viewport

    property color themeAccent: root.themeAccent
    readonly property bool compactMode: width < 1200 || height < 680
    readonly property real layoutScale: Math.min(width / 1920, height / 1080)

    width: 1920
    height: 1080
    color: "#000000"

    Rectangle {
        id: root

        property color themeAccent: config.brand || config.accent || "#ff8c00"

        width: viewport.width / viewport.layoutScale
        height: viewport.height / viewport.layoutScale
        scale: viewport.layoutScale
        transformOrigin: Item.TopLeft
        visible: !viewport.compactMode
        color: "#000"

        Common.Wallpaper {
            anchors.fill: parent
            source: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
            fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
            fillMode: Image.PreserveAspectFit
        }

        FontLoader {
            id: customFont

            source: "assets/font.ttf"
        }

        Rectangle {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 112 / viewport.layoutScale
            anchors.margins: 60
            width: 350
            height: 314
            color: root.themeAccent
            radius: 30
            border.color: "#fff"
            border.width: 6

            Column {
                anchors.centerIn: parent
                spacing: 15

                Text {
                    text: "BATTLE!"
                    font.family: customFont.name
                    font.pixelSize: 42
                    color: "#fff"
                }

                Common.UsernamePicker {
                    id: u

                    objectName: "usernameField"
                    controller: auth
                    Accessible.name: qsTr("Username")
                    width: 250
                    height: 45

                    background: Rectangle {
                        color: "#fff"
                        radius: 22.5
                    }

                    font.family: "sans-serif"
                    font.pixelSize: 20
                    foreground: root.themeAccent
                }

                TextField {
                    id: p

                    objectName: "passwordField"
                    onTextEdited: auth.dismissError()
                    Accessible.description: auth.rejected ? auth.errorMessage : ""
                    enabled: !auth.busy
                    Accessible.name: qsTr("Password")
                    width: 250
                    height: 45
                    focus: true
                    placeholderText: qsTr("Password")
                    placeholderTextColor: color
                    echoMode: TextInput.Password
                    font.family: "sans-serif"
                    font.pixelSize: 22
                    color: root.themeAccent
                    onAccepted: auth.login(auth.username, p.text, auth.sessionIndex)

                    Common.FieldFocus {
                        controller: auth
                    }

                    background: Rectangle {
                        color: "#fff"
                        radius: 22.5
                    }
                }

                Common.LoginSubmit {
                    objectName: "loginButton"
                    width: 250
                    accent: root.themeAccent
                    enabled: !auth.busy
                    onClicked: auth.login(auth.username, p.text, auth.sessionIndex)
                }
            }
        }

        // Injected Top-Center Clock
        Column {
            id: clockGroup
            objectName: "themeClock"

            anchors.top: parent.top
            anchors.topMargin: 40
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 2
            z: 10

            Text {
                id: injectedClockTime

                text: Qt.formatTime(new Date(), "hh:mm")
                font.family: customFont.name
                font.pixelSize: 72
                color: "#ffffff"
                style: Text.Outline
                styleColor: "#66000000"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Text {
                id: injectedClockDate

                text: Qt.formatDate(new Date(), "dddd, MMMM d")
                font.family: "sans-serif"
                font.pixelSize: 20
                color: "#ffffff"
                style: Text.Outline
                styleColor: "#66000000"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: {
                    injectedClockTime.text = Qt.formatTime(new Date(), "hh:mm");
                    injectedClockDate.text = Qt.formatDate(new Date(), "dddd, MMMM d");
                }
            }
        }

        Rectangle {
            x: clockGroup.x - 24
            y: clockGroup.y - 12
            width: clockGroup.width + 48
            height: clockGroup.height + 24
            radius: 12
            color: "#b3000000"
            z: 9
        }

        Common.AuthController {
            id: auth

            passwordField: viewport.compactMode ? compact.passwordField : p
        }
    }

    Composition {
        surface: "#f2fff4e0"
        foreground: "#713c13"
        fontFamily: "sans-serif"
        cornerRadius: 22
        treatment: "pill"
        id: compact

        anchors.fill: parent
        visible: viewport.compactMode
        controller: auth
        accent: root.themeAccent
        title: "HILDA & TEPIG"
        wallpaperSource: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
        fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
    }

    Common.SystemBar {
        id: systemBar
        anchors.left: viewport.compactMode ? undefined : parent.left
        anchors.leftMargin: viewport.compactMode ? 0 : 40
        anchors.horizontalCenter: viewport.compactMode ? parent.horizontalCenter : undefined
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        controller: auth
        accent: root.themeAccent
        surface: "#f2fff4e0"
        foreground: "#713c13"
        cornerRadius: 22
        controlRadius: 18
        fontFamily: "sans-serif"
        treatment: "pill"
    }

    Common.LoginStatus {
        treatment: "pill"
        signingInText: qsTr("Beginning the battle…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: root.themeAccent
        title: "HILDA & TEPIG"
        fontFamily: viewport.compactMode ? compact.fontFamily : (viewport.compactMode ? "sans-serif" : p.font.family)
        surface: viewport.compactMode ? compact.surface : (viewport.compactMode || !p.background || p.background.color.a < 0.5 ? "#ed171717" : p.background.color)
        foreground: viewport.compactMode ? compact.foreground : (viewport.compactMode || !p.background || p.background.color.a < 0.5 ? "#ffffff" : p.color)
        cornerRadius: viewport.compactMode ? compact.cornerRadius : (viewport.compactMode ? 10 : 20)
        controller: auth
    }
}
