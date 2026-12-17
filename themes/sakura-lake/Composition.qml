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
        Text { x: 30; y: 55; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 34; objectName: "greeterTitle";  }
        Text { x: stage.width-200; y: 48; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 48; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: 24; y: stage.height-240; width: stage.width-48; height: 104; color: design.surface; radius: 48; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: 48; y: stage.height-212; width: stage.width-96; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 24; horizontal: true; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 32; y: 105; text: "A quiet moment"; color: "#fff5fa"; font.family: "serif"; font.pixelSize: 22;  }
    }
}
