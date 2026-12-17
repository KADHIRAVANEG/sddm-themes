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
        Text { objectName: "greeterTitle"; x: 32; y: 55; text: "Night drive"; color: design.accent; font.family: "sans-serif"; font.pixelSize: 54; font.italic: true; }
        Rectangle { x: stage.width-370; y: 190; width: 340; height: 280; color: "#ed120d20"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: stage.width-346; y: 211; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 42; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-346; y: 275; width: 292; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: 32; y: 126; width: 220; height: 4; color: "#25dfde"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}
