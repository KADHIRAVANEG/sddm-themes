// Theme-owned composition. Shared components provide behavior only.
import QtQuick 2.15
import "components" as Common

Common.CompactGreeter {
    id: design
    passwordField: form.passwordField
    Item {
        id: stage
        width: design.width / design.unit
        height: design.height / design.unit
        scale: design.unit
        transformOrigin: Item.TopLeft
        Text { x: 34; y: 60; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 76; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); font.italic: true; }
        Text { x: 36; y: 145; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 20; objectName: "greeterTitle";  }
        Rectangle { x: 32; y: stage.height-238; width: stage.width-64; height: 100; color: "#ed090d10"; radius: 48; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: 56; y: stage.height-212; width: stage.width-112; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 24; horizontal: true; underline: false; fontFamily: "sans-serif" }
    }
}
