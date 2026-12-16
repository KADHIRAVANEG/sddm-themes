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

    Item {
        id: scene
        width: viewport.width / viewport.layoutScale
        height: viewport.height / viewport.layoutScale
        scale: viewport.layoutScale
        transformOrigin: Item.TopLeft
        visible: !viewport.compactMode

        Common.Wallpaper {
            anchors.fill: parent
            source: Qt.resolvedUrl(config.background || "assets/wallpaper.mp4")
            fallbackSource: Qt.resolvedUrl("assets/thumbnail.jpg")
        }
        Rectangle {
            anchors.fill: parent
            color: "#33000000"
        }
        Rectangle {
            anchors.right: parent.right
        anchors.rightMargin: 110
            anchors.verticalCenter: parent.verticalCenter
            width: 400
            height: 480
            radius: 0
            color: "#e9161621"
            border.color: viewport.themeAccent
            border.width: 3
            Column {
                anchors.fill: parent
                anchors.margins: 34
                spacing: 16
                Text {
                    objectName: "greeterTitle"
                    width: parent.width
                    text: "SUNSET HOURS"
                    color: viewport.themeAccent
                    font.family: "Monospace"
                    font.pixelSize: 24
                    font.bold: true
                    wrapMode: Text.WordWrap
                }
                Text {
                    id: clock
                    objectName: "themeClock"
                    text: Qt.formatDateTime(new Date(), "HH:mm")
                    color: "#ffffff"
                    font.family: "Monospace"
                    font.pixelSize: 56
                    Timer { interval: 1000; running: true; repeat: true; onTriggered: clock.text = Qt.formatDateTime(new Date(), "HH:mm") }
                }
                Text {
                    text: "PIXEL SKYSCRAPERS"
                    color: viewport.themeAccent
                    font.family: "Monospace"
                    font.pixelSize: 13
                    font.letterSpacing: 2
                }
                Common.UsernamePicker {
                    objectName: "usernameField"
                    controller: auth
                    width: parent.width
                    height: 46
                    foreground: "#ffffff"
                    font.family: "Monospace"
                    background: Rectangle { color: "#c6242832"; border.color: viewport.themeAccent; radius: 0 }
                }
                TextField {
                    id: password
                    objectName: "passwordField"
                    onTextEdited: auth.dismissError()
                    Accessible.description: auth.rejected ? auth.errorMessage : ""
                    Accessible.name: qsTr("Password")
                    width: parent.width
                    height: 46
                    placeholderText: qsTr("Password")
                    placeholderTextColor: "#c5cbd2"
                    color: "#ffffff"
                    font.family: "Monospace"
                    echoMode: TextInput.Password
                    enabled: !auth.busy
                    onAccepted: auth.login(auth.username, text, auth.sessionIndex)
                    background: Rectangle { color: "#c6242832"; border.color: auth.rejected ? "#f1767b" : viewport.themeAccent; radius: 0 }
                }
                Common.LoginSubmit {
                    objectName: "loginButton"
                    width: parent.width
                    height: 48
                    accent: viewport.themeAccent
                    enabled: !auth.busy
                    onClicked: auth.login(auth.username, password.text, auth.sessionIndex)
                }
            }
        }
    }
    Common.AuthController { id: auth; passwordField: viewport.compactMode ? compact.passwordField : password }
    Common.CompactGreeter {
        id: compact
        anchors.fill: parent
        visible: viewport.compactMode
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
        surface: "#e9161621"
        foreground: "#ffffff"
        cornerRadius: 0
        controlRadius: 0
        fontFamily: "Monospace"
        treatment: "pixel"
    }
    Common.LoginStatus {
        treatment: "pixel"
        signingInText: qsTr("Opening the skyline…")
        failedText: qsTr("The skyline turned you back. Try again.")
        compactMode: viewport.compactMode
        accent: viewport.themeAccent
        title: "PIXEL SKYSCRAPERS"
        fontFamily: "Monospace"
        surface: "#e9161621"
        foreground: "#ffffff"
        cornerRadius: 0
        controller: auth
    }
}
