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
        Text { objectName: "greeterTitle"; x: 30; y: 55; text: "AFTER\nDARK"; color: "#f2cee5"; font.family: "monospace"; font.pixelSize: 62;  }
        Rectangle { x: 30; y: 265; width: stage.width-60; height: 170; color: "#ed17172c"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 52; y: 280; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 32; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 52; y: 345; width: stage.width-104; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: true; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: 30; y: 265; width: stage.width-60; height: 4; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
