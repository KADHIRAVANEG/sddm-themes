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

        property color themeAccent: config.brand || config.accent || "#00ff44"

        width: viewport.width / viewport.layoutScale
        height: viewport.height / viewport.layoutScale
        scale: viewport.layoutScale
        transformOrigin: Item.TopLeft
        visible: !viewport.compactMode
        color: "#000"

        FontLoader {
            id: customFont

            source: "assets/font.ttf"
        }

        Common.Wallpaper {
            anchors.fill: parent
            source: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
            fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
            fillMode: Image.PreserveAspectFit
        }

        Rectangle {
            anchors.left: parent.left
            width: 500
            height: parent.height
            color: "#dd000000"
            border.color: root.themeAccent
            border.width: 2
        }

        Column {
            anchors.left: parent.left
            anchors.leftMargin: 50
            anchors.verticalCenter: parent.verticalCenter
            spacing: 30

            Text {
                text: "ZORO // DRAGON"
                color: root.themeAccent
                font.family: customFont.name
                font.pixelSize: 34
                font.bold: true
            }

            Common.UsernamePicker {
                id: u

                objectName: "usernameField"
                controller: auth
                Accessible.name: qsTr("Username")
                width: 350
                height: 50

                background: Rectangle {
                    color: "#2200ff44"
                    border.color: root.themeAccent
                }

                foreground: root.themeAccent
                font.pixelSize: 20
            }

            TextField {
                id: p

                placeholderTextColor: color
                objectName: "passwordField"
                onTextEdited: auth.dismissError()
                Accessible.description: auth.rejected ? auth.errorMessage : ""
                enabled: !auth.busy
                Accessible.name: qsTr("Password")
                width: 350
                height: 50
                placeholderText: "PASSWORD"
                focus: true
                echoMode: TextInput.Password
                color: "#fff"
                font.pixelSize: 18
                onAccepted: auth.login(auth.username, p.text, auth.sessionIndex)

                Common.FieldFocus {
                    controller: auth
                }

                background: Rectangle {
                    color: "#11ffffff"
                    border.color: root.themeAccent
                }
            }

            Rectangle {
                width: 350
                height: 50
                color: root.themeAccent

                Text {
                    anchors.centerIn: parent
                    text: "UNLEASH"
                    color: "#000"
                    font.bold: true
                    font.pixelSize: 18
                }

                Common.ActionArea {
                    Accessible.name: qsTr("Sign in")
                    objectName: "loginButton"
                    enabled: !auth.busy
                    anchors.fill: parent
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
        surface: "#ed001708"
        foreground: "#c8ffd4"
        fontFamily: "sans-serif"
        cornerRadius: 0
        treatment: "stripe"
        id: compact

        anchors.fill: parent
        visible: viewport.compactMode
        controller: auth
        accent: root.themeAccent
        title: "ZORO DRAGON"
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
        accent: root.themeAccent
        surface: "#ed001708"
        foreground: "#c8ffd4"
        cornerRadius: 0
        controlRadius: 0
        fontFamily: "sans-serif"
        treatment: "stripe"
    }

    Common.LoginStatus {
        treatment: "stripe"
        signingInText: qsTr("Awakening the dragon…")
        failedText: qsTr("Sign-in failed. Check your password and try again.")
        compactMode: viewport.compactMode
        accent: root.themeAccent
        title: "ZORO DRAGON"
        fontFamily: viewport.compactMode ? compact.fontFamily : (viewport.compactMode ? "sans-serif" : p.font.family)
        surface: viewport.compactMode ? compact.surface : (viewport.compactMode || !p.background || p.background.color.a < 0.5 ? "#ed171717" : p.background.color)
        foreground: viewport.compactMode ? compact.foreground : (viewport.compactMode || !p.background || p.background.color.a < 0.5 ? "#ffffff" : p.color)
        cornerRadius: viewport.compactMode ? compact.cornerRadius : (viewport.compactMode ? 10 : 0)
        controller: auth
    }
}
