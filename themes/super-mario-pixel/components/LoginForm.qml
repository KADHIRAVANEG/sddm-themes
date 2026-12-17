import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: form
    property var controller
    property color accent: "#ffffff"
    property color foreground: "#ffffff"
    property color surface: "#e020252c"
    property real cornerRadius: 0
    property bool horizontal: false
    property bool underline: false
    property string fontFamily: "sans-serif"
    property alias passwordField: password
    implicitHeight: horizontal ? 48 : 172
    height: implicitHeight
    UsernamePicker {
        id: user
        objectName: "usernameField"
        controller: form.controller
        foreground: form.foreground
        width: form.horizontal ? (form.width - 24) * 0.36 : form.width
        height: 48
        font.pixelSize: 18
        font.family: form.fontFamily
        background: Rectangle {
            color: form.surface
            radius: form.cornerRadius
            border.width: form.underline ? 0 : 1
            border.color: Qt.rgba(form.foreground.r, form.foreground.g, form.foreground.b, 0.35)
            Rectangle { visible: form.underline; height: 1; width: parent.width; anchors.bottom: parent.bottom; color: form.foreground }
        }
    }
    TextField {
        id: password
        objectName: "passwordField"
        x: form.horizontal ? user.width + 12 : 0
        y: form.horizontal ? 0 : 62
        width: user.width
        height: 48
        color: form.foreground
        font.pixelSize: 18
        font.family: form.fontFamily
        placeholderText: qsTr("Password")
        placeholderTextColor: Qt.rgba(form.foreground.r, form.foreground.g, form.foreground.b, 0.65)
        echoMode: TextInput.Password
        enabled: !form.controller.busy
        Accessible.name: qsTr("Password")
        Accessible.description: form.controller.rejected ? form.controller.errorMessage : ""
        onTextEdited: form.controller.dismissError()
        onAccepted: submit.clicked()
        background: Rectangle {
            color: form.surface
            radius: form.cornerRadius
            border.width: form.underline ? 0 : 1
            border.color: form.controller.rejected ? "#ee6677" : password.activeFocus && password.focusReason !== Qt.MouseFocusReason ? form.foreground : Qt.rgba(form.foreground.r, form.foreground.g, form.foreground.b, 0.35)
            Rectangle { visible: form.underline; height: 1; width: parent.width; anchors.bottom: parent.bottom; color: form.controller.rejected ? "#ee6677" : form.foreground }
        }
    }
    LoginSubmit {
        id: submit
        objectName: "loginButton"
        x: form.horizontal ? password.x + password.width + 12 : 0
        y: form.horizontal ? 0 : 124
        width: form.horizontal ? form.width - x : form.width
        height: 48
        accent: form.accent
        cornerRadius: form.cornerRadius
        enabled: !form.controller.busy
        onClicked: form.controller.login(form.controller.username, password.text, form.controller.sessionIndex)
    }
}
