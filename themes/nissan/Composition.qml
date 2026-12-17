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
        Rectangle { x: stage.width-390; y: 185; width: 360; height: 295; color: "#ee17130c"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: stage.width-390; y: 185; width: 360; height: 8; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: stage.width-366; y: 214; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 26; objectName: "greeterTitle";  }
        Text { x: stage.width-366; y: 257; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 32; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-366; y: 305; width: 312; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 30; y: 60; text: "DRIFT"; color: design.accent; font.family: "sans-serif"; font.pixelSize: 76; font.italic: true; font.bold: true; }
    }
}
