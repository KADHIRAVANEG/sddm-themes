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
        Text { x: 30; y: 45; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 40; objectName: "greeterTitle"; font.bold: true; }
        Text { x: stage.width-180; y: 110; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 40; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: 20; y: stage.height-220; width: stage.width-40; height: 100; color: "#f00e0a0a"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 20; y: stage.height-220; width: stage.width-40; height: 8; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: 40; y: stage.height-190; width: stage.width-80; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: true; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 30; y: 105; text: "Demon garage"; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 20;  }
    }
}
