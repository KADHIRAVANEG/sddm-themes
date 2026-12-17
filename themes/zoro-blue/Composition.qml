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
        Rectangle { x: 25; y: stage.height-385; width: 330; height: 275; color: "#e2071c2c"; radius: 0; border.color: design.accent; border.width: 2;  }
        Text { objectName: "greeterTitle"; x: 48; y: stage.height-365; text: "ASHURA"; color: design.accent; font.family: "serif"; font.pixelSize: 40; font.bold: true; }
        Common.LoginForm { id: form; x: 48; y: stage.height-285; width: 284; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { x: stage.width-220; y: 50; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 62; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
    }
}
